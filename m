From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] darwin.graphics_cmds: add support for BigTIFF
Date: Fri, 09 Oct 2026 04:07:10 +0000
Message-ID: <571979.patch.0b6e7bcc3db6@nixpkgs.nixlore.dev>
In-Reply-To: <571979@nixpkgs.nixlore.dev>
References: <571979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571979/commits/0b6e7bcc3db69945cda4ebc58325222a33fd1231
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gr/graphics_cmds/extra-bins/tiffutil        |  10 ++++++++--
 .../darwin/by-name/gr/graphics_cmds/package.nix |   6 +++++-
 .../tests/data/expected-bigtiff-image.tiff      | Bin 0 -> 27424 bytes
 .../tests/data/input-test-file-bigtiff.tiff     | Bin 0 -> 20064 bytes
 .../by-name/gr/graphics_cmds/tests/tiffutil.sh  |  10 ++++++++++
 5 files changed, 23 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-bigtiff-image.tiff
 create mode 100644 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/input-test-file-bigtiff.tiff

diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/tiffutil b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/tiffutil
index 155fe75ca9f1..9635575da3da 100755
--- a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/tiffutil
+++ b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/tiffutil
@@ -80,8 +80,14 @@ set_resolution() {
     local dpi_x=$3
     local dpi_y=$4
 
-    @exiftool@ -q -overwrite_original \
-        -IFD$offset:XResolution=$dpi_x_num/$dpi_x_dem -IFD$offset:YResolution=$dpi_y_num/$dpi_y_dem -- "$out"
+    # Using exiftool allows for rationals to be set exactly, but it doesn’t support BigTIFF.
+    if @file@ "$out" | @grep@ -q "Big TIFF"; then
+        @tiffset@ -s 282 $(@bc@ --scale=10 -e "$dpi_x") "$out"
+        @tiffset@ -s 283 $(@bc@ --scale=10 -e "$dpi_y") "$out"
+    else
+        @exiftool@ -q -overwrite_original \
+            -IFD$offset:XResolution=$dpi_x -IFD$offset:YResolution=$dpi_y -- "$out"
+    fi
 }
 
 usage() {
diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/package.nix b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/package.nix
index 1bbf24436618..15ea449166b0 100644
--- a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/package.nix
+++ b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/package.nix
@@ -6,6 +6,7 @@
   exiftool,
   file,
   gavin-bc,
+  gnugrep,
   gnused,
   jq,
   kyua,
@@ -43,13 +44,16 @@ stdenvNoCC.mkDerivation {
       --replace-fail '@cut@' ${lib.getExe' coreutils "cut"} \
       --replace-fail '@echo@' ${lib.getExe' coreutils "echo"} \
       --replace-fail '@exiftool@' ${lib.getExe exiftool} \
+      --replace-fail '@file@' ${lib.getExe file} \
+      --replace-fail '@grep@' ${lib.getExe gnugrep} \
       --replace-fail '@jq@' ${lib.getExe jq} \
       --replace-fail '@tail@' ${lib.getExe' coreutils "tail"} \
       --replace-fail '@sed@' ${lib.getExe gnused} \
       --replace-fail '@seq@' ${lib.getExe' coreutils "seq"} \
       --replace-fail '@tiffcp@' ${lib.getExe' libtiff "tiffcp"} \
       --replace-fail '@tiffdump@' ${lib.getExe' libtiff "tiffdump"} \
-      --replace-fail '@tiffinfo@' ${lib.getExe' libtiff "tiffinfo"}
+      --replace-fail '@tiffinfo@' ${lib.getExe' libtiff "tiffinfo"} \
+      --replace-fail '@tiffset@' ${lib.getExe' libtiff "tiffset"}
 
     chmod a+x build/*
 
diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-bigtiff-image.tiff b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-bigtiff-image.tiff
new file mode 100644
index 0000000000000000000000000000000000000000..d4cc147b7b244094776ec663cec46eca99ce7179
GIT binary patch
literal 27424
zcmebD)MnsdU|={9!vF^V85sT#Bxd+Ouy7##4zhb-eLt{qKkEO1j{VX22c^M*!~>lI
z2GZ{!yGQ*$upt17gMq{Y>-*92Zy@6yWcO(N4{Qj4;$R^0!1{hP{|{u`gX|uS|A7qw
zP#g>-9$4Rx=Kq0=dyw6u@jtL30E&Zw!~^U5(fmJ<aSyV4H2w!R1VC{xka%EyKbrps
zGVVckkH-JNh5#rI1`-df???0hK*l}D?$P)k;1C$_EC61HFo48>E`RtxfF6fhJ?j5~
zT>=A*h5@5S<9{^%2Qm!|Si*-|Jdl0|*$s8ZfKebf3?v>fk3%gUNWX*ZhB{-wD3BWl
z5)YWip%xFM-$8amoiSh($PELD2h8J8iwDy0AiJT?7%&RthJnNb=5eUS1L=2=-B4!?
z7zJ{}K;i-OIMm{S^gGCIs51tP0=Z!z@ql?8YVkn&9b`Au83RUv+%S-Mz&sAMcp&`_
zvK#7*0i!@}7)U%|9*0^ykbVc*4RywVQ6M)ABpxu2LoFUizk}?CI%B{nkQ)XP517ZH
z77wJ~L3Tr(F<=zP4Fib>%;Qjt2h#5#yP?h)Fbd>`fy4vmaj3-u>35LbP-hGfB?hyX
zk(q%J%65R#j9A2&7?~MZpz<6H5Xg+A4rT@$k{A<IJr|M~Or0R30Nh>ys5&7m>O_&m
zVD^h4iNV|~j$|GKR8WeM6>i7bGZPpX7?>EOF~k@dWRT2*xlayB9mshgad|9a8c2F!
z{?%k;W`MC7pf0duWQB`yIDt%LV6bOoWnhCa8E!a27(rOfD{g0J@Zf>SOF;EPcnl1!
zuLBtv7#bK3e_a6*Vmf=q2ShVM=mrJ|&A`-u=qpHEz+7qph-T7m=VD-BP+(wS;PLRu
z%*$sIU|`72D=7+ccT$Lmj8b4f$H2tE$-u^7$iR@8TwLHA>=pvj=;`XLP#olr=8A9E
zAl|&J>k*&;G8CkgSS*-aP*lRez!<>5z+jw`TAa+lz}UjTz>rg3QUDVFz`(#Dl9UZ%
zGl7zTNKr&&6axd31V}s`!qx$?lOSwR?2Dx2=A|$&FoE1$kdm7MVjp2(VCX0-O-*57
zU<L(JTUlmmIRgXp6$S<dm7LPtOa=z#A0TsbQxl6B7+63du2PbkoWa1rVgL%LqL3hG
z1_l-z1_lnEbR>2X61ya|q6Fk|=lp`oqRjM+5(SN9O$9?sOA7^$)bgCvk`mp3#N_P6
zq7((^{M>@Xyh;WJh@U~a7=%D!tKjMCY-VU_W~OVTX9yOC5O^gaN(hn>kx|h2`5Xw2
zGe)s92r-0qgjoI}1_q0-3=GT@5MoI)85p*=GB8NoLWrp>U|`^HVPM#H9?3sqp!AYa
zQc_^0uU}qXu9umbtOp8ExJ3jNz*XXAAlat}vJW113NEQ>iKRIu3ZPV-oS&0lTBJ~1
zkeHmRpo^Y}$<~PEEF^d61f`~>7NzDTrz(VHrj}>sr7Jk+=cQzpWaj57Wai<DVKTKL
zxdFt4q-zES2H_?D7)0Xr7zECXFfhM8!@wfU&A=QpkAZ=K5gu<ooM8;0oEI+t9Fp!q
zCV*20n1LXe`auO~ab`L={Wu4OC?uB_l|ke|*^+^kfs28kL4-k)L5@M0L4!e;!HB_}
z!J5H=!Ii;_!Ji?7A(A1EA(<hAA(x?up`4+Hp^>4Dp_^d>!&HV@4D%V5Fsx))$FPZE
zJHsA^gAB(QPBUC!xXN&w;Q_-_hSv-q7``$5W@Kb!XXIrRW|U-<XH;d>W;9~7V6<a&
zW%OYTVvJ-=U`%JsV=QH?VQgmXW}L)0i*X_2O2&<hI~fl$o@Bhpc$4uV<4eX*jK7$e
znRu8)m}HsMnDm(}m>ikBnL?OinbMgGnW~stnEIGzFfC$Q!?ca*Ak%54t4t4=UNe1V
zW?<%K7GqXq)@8O}c4qcxj$%$@E@G}@?qZ(Cyoh-n^DgG&%$J!TFu!5`$->4W%%Z@e
z%VN#q!4k@n%u>iw$I`<xi)97NHkKnSmsuXNd|>&<%F8Ols?BP}>d6|xn$B9z+QvGK
zbs6hc)}yRfS)a0gV`F0zV^e1{XY*i-WXoc!X6s>_%eJ2F0NX{j$82BO+1Vx8wb^ai
z{n-=QOW51kXR@zh-_L%D{VDqo4sH&44kHdXjwp^ijwX(29IH6?aa`hf&heX5fK!#z
ziqoGng|m{gpK}T4F3$6uPdR^c3391(*>Z(&WpOof&EQ(cb(HH4*Jo~SZY6F@?m+HL
z?gs7|+#9%0a6jb!$s@$0#pBEq!&A!B$FrR00MAXH&%C_6YP=4-QM@I*eY`7q5A)vR
z{lO>9r^n~Xm%>-iH=A!8-zC0x{G9x%{Eqx_{8jwZ_&4*P=YJ!>DWE3cERZNrCoo%J
zr@(cAuY$sYhJyZrxq>}{s{~I9z7S#;QWJ6&N)c)iS}b%}=&>-fu(GhTaI$c-@Dkyp
z!cRrmMASt*MY2S?Mb?U(6Zs%2Bx)iWCR!mnTXe7J12JYXH8D@I9I<|}O=8!?eu>M9
zJBp`@cZ#nQza;)$LR!K>B2}VGV!gywiC>ZmlCF~3k`pDjOWu`Yk<yY1lq#2+Cv{Zn
zjkJigwREy{m-Hs-TQW>CS~5X0)iR4^&d7X~m6LUsEs&ildsz03oS2-0T$bDvxqWgk
z<%Q+#<TK@`$nTebr68){sF0&DL*a<R2Spi055-c&g^K4Ce=Dggg(@{Etyj9M%%yCh
zoTfZQ`H=Dl6?qk3l^T`RDz{WQRV`FARHv&RSN*Q0t`@G=uC`t6g}Q{gr+St8YV|uB
zyc+fzg&K=Au4uApT4-i#&ego2#iV7bm7z6T>%2CTwwZRO_FV0YI;=XDI(a&abgt|2
z=sN0_>8{p&s3)f9qt~RjUGJT~ihh*-ME&FX{|rnGatxLj+%^<4^fGKR+-3O5NXsbM
zXtvQ6V_su7<9g#A#ve_zO;SzfncOfHHuW`aH$7zf*Ua3k$ZVb2OLG<T1oJuO*DXXW
z0xWtgPFS*9I$73R?y>x7WoA`kwaMzewXSux^(yNZHtII1HcM<C+bY>6+Ag$xV5eZ0
zV7I{TfxV)AqWvQKM-IvkDGtjVo;zwfW;w2LeCK4~ROGbP>ASO)bFK3M7iJfCmoArc
zu0pP%uCrY4xhc7&yRCNn;BM+(?S8<6)x+CkqQ`YlS<ht8m7X8G%)M&8j(GEU2Yb)*
ze&nO&Q{=PDm&w=5ce3vtKUKdxzwQ1E{+|Am{qF{-2NVYE4rB`q2%H`GEXXjZCg^yu
zaBzI^s^D)SP9gmvw?j2TOG6KZ@rT8Ptql7f?h-yJ{6U0%L~X?BNU6xo$Q@DaQDITb
zqP|AEMo*1?8e<yM7IQ6DJ+>nDWSmr7PTbyj{`kcB%?Ydt;R&k}{v`S*E=v5G<e4-l
z=|i$}^7Q1_DGn)9QeLLorcO$Io@SdiDeXnNZTjT&ml^gM(=y&<I%m$x{FvpDH9zZn
zwtx2W?Eg98IqP#dauafQ<_YCx=N-wH%dg14SfE|dR`8(Es&H!Iha&HyWyOrevBf(|
zL`n)u&Xj7Dww69Dvn!ij_M<$kd~=0hMP9|3O0CMy%I8&XRZFW`s*|e^)hO09);z3r
ztX){gSeI0Hs9w3grT%Gyd&7!GuEy-fvrPs~lbXIXhd1wPk!@*cdEDyWy1I?8t*GsK
zyLJ2g4wjD0j&q&HoijWCb)|Hj>Ne<}*8Qg^x#v``VegFI|9xqF=lae1=S^UnkT>Dl
zMEi*=CJ9cen)G<G@8oS$6sB}d`7$+r>d9#))8<d-nqE5n!3>`nJ7%iPoG|mxtc+P#
zXFJVaKSyRx=bZ0zQ|4Zp=P+;GeA)Tk^M5VKTySHd`@(ID)D}%!%(l2}@v|jiOO7wK
zSh{kV)Uxhnf0ySif3PBG#gUcfD_5?PS=GOqX?5x9muq6yTv+R}cE>v1bqm*vt?%Bz
zu%UFrtBna8uWj<)bZE21=5<?Cx6IipytQi^<F?9eAGT*~f3PER$HkpqI}h!$-nDhN
z-tOgl6!*;DE4sITAJ@K?egF4Y?f-h9;J}-M=?5Plia&JwaKzy&M*@$WJL-M(#4)#H
zhmSiR-+#jP#GaE@CwHE*IJNz>+39U(OwVjRYkGF;IkR)y&YPd#al!J!u8TGo_g%8T
zbnvpv<zrVoubjT>clF}6&}%oY$6SAKBjv`6n>jZ>-YUEG`*y<});nEy1@2C}Cv$Jn
zea-vpADBJZ`_Sd#nMc8oZa+?b{Q61plRr;ep7B1L_FVq?$`?j2_Plg^dEr&`tEaCE
zUjKg6_EzxioOc@Uw!C+Ef96BPho>KlKK}pI^I7uq@-HS|4t)*ydhc8Ax8L8pen|dU
z@zdhx@n7M;p8qcY!~SQ+U(LU}{(1kq^FR0h|H06og!Q>JK<ya@1_pBali<b;0|SFN
zavx3s+)-j6u0P2{_x_{>)W696Ne`$Pq5fnAR2`%p$G`yViwi&l0=>UTYJYRIe>vK}
zg!eUIiHw1P0U<Wpzr@=yMGCXg{^e-@a<qRr+P@s_Uyk-KNBftf{maq*C8TjgulY(?
z|FR<vVlVCcmyB5EE9u|AoB{POa{qD#RE$vn@&;5LB*aGhm!SE@(fLa(lbf&vLV!l}
q8%O6aktg9t=PyU+FGuGuN9Qj`=PyU+FGuGuN9Qj`=PyZ{zXSkUD;eAX

literal 0
HcmV?d00001

diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/input-test-file-bigtiff.tiff b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/input-test-file-bigtiff.tiff
new file mode 100644
index 0000000000000000000000000000000000000000..d9d4a1c68b6eb51b4fead68d7490b310ab51d5f6
GIT binary patch
literal 20064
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

literal 0
HcmV?d00001

diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/tiffutil.sh b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/tiffutil.sh
index f8e30459d335..611c5d72726f 100755
--- a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/tiffutil.sh
+++ b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/tiffutil.sh
@@ -590,6 +590,14 @@ no_args_displays_usage_body() {
     atf_check -s exit:1 -o inline:"$expected_message" tiffutil
 }
 
+atf_test_case supports_big_tiff
+supports_big_tiff_body() {
+    expected_message="1 image written to out.tiff.\n"
+    atf_check -s exit:0 -o inline:"$expected_message" tiffutil -cat \
+        "$(atf_get_srcdir)/data/input-test-file-bigtiff.tiff"
+    atf_check -s exit:0 -o ignore tiffcmp "$(atf_get_srcdir)/data/expected-bigtiff-image.tiff" out.tiff
+}
+
 atf_init_test_cases() {
     atf_add_test_case none_writes_out_tiff_with_no_compression
     atf_add_test_case none_with_too_many_filenames_fails_with_an_error
@@ -633,4 +641,6 @@ atf_init_test_cases() {
 
     atf_add_test_case missing_out_filename_treats_out_as_filename
     atf_add_test_case no_args_displays_usage
+
+    atf_add_test_case supports_big_tiff
 }
