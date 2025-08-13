From: "Moritz Heidkamp" <moritz@twoticketsplease.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] chickenPackages.chickenEggs: update
Date: Wed, 13 Aug 2025 19:10:12 +0000
Message-ID: <433457.patch.2d8017416ec4@nixpkgs.nixlore.dev>
In-Reply-To: <433457@nixpkgs.nixlore.dev>
References: <433457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433457/commits/2d8017416ec452619e45861557e3458798d1ddf9
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The llama egg declares a dependency on srfi-4 which is actually part of CHICKEN itself and not an
egg. To salvage it, we remove such bogus dependencies now.
---
 .../compilers/chicken/5/default.nix           |  11 +-
 .../development/compilers/chicken/5/deps.toml | 204 +++++++++++-------
 .../compilers/chicken/5/overrides.nix         |  11 +
 3 files changed, 150 insertions(+), 76 deletions(-)

diff --git a/pkgs/development/compilers/chicken/5/default.nix b/pkgs/development/compilers/chicken/5/default.nix
index ec930ef13446..46212f341c2b 100644
--- a/pkgs/development/compilers/chicken/5/default.nix
+++ b/pkgs/development/compilers/chicken/5/default.nix
@@ -3,7 +3,14 @@
   newScope,
   fetchurl,
 }:
-
+let
+  # Some eggs mistakenly declare dependencies on modules which are part of chicken itself and thus
+  # need not (and cannot) be installed as eggs. Instead of marking such eggs as broken, we remove
+  # these invalid dependencies.
+  invalidDependencies = [
+    "srfi-4"
+  ];
+in
 lib.makeScope newScope (self: {
 
   fetchegg =
@@ -39,7 +46,7 @@ lib.makeScope newScope (self: {
         self.eggDerivation {
           name = "${pname}-${version}";
           src = self.fetchegg (eggData // { inherit pname; });
-          buildInputs = map (x: eggself.${x}) dependencies;
+          buildInputs = map (x: eggself.${x}) (lib.subtractLists invalidDependencies dependencies);
           meta.homepage = "https://wiki.call-cc.org/eggref/5/${pname}";
           meta.description = synopsis;
           meta.license =
diff --git a/pkgs/development/compilers/chicken/5/deps.toml b/pkgs/development/compilers/chicken/5/deps.toml
index 85c22bbfe817..0622d7a3ea77 100644
--- a/pkgs/development/compilers/chicken/5/deps.toml
+++ b/pkgs/development/compilers/chicken/5/deps.toml
@@ -114,9 +114,9 @@ version = "0.6"
 [apropos]
 dependencies = ["utf8", "srfi-1", "symbol-utils", "check-errors"]
 license = "bsd"
-sha256 = "1k3n7j34rr7rwb66ba8iygzcpa6jy1ghfhxkfgyrq7rjrimjk1i0"
+sha256 = "0z546hhrva65kgfm1620w0hg95h016yq2r1mjnx89r0bmmibviv3"
 synopsis = "CHICKEN apropos"
-version = "3.11.2"
+version = "3.11.3"
 
 [arcadedb]
 dependencies = ["medea"]
@@ -177,9 +177,9 @@ version = "0.7.0"
 [awful-salmonella-tar]
 dependencies = ["awful", "srfi-1", "srfi-13"]
 license = "bsd"
-sha256 = "1zqzhafsbc64y344pax7z68vxfigwd8rcmgafqp6knn948lamrb3"
+sha256 = "05rzaj4qxxjncvqpvrmclybm4biyxir54h43cbqss1kp2crhzpc4"
 synopsis = "Serve salmonella report files out of tar archives"
-version = "0.0.4"
+version = "0.0.5"
 
 [awful-sql-de-lite]
 dependencies = ["awful", "sql-de-lite"]
@@ -310,9 +310,9 @@ version = "1.4.1"
 [blas]
 dependencies = ["bind", "compile-file", "srfi-13"]
 license = "bsd"
-sha256 = "1gx22ycqc3jpcmv16644ay9cygh535di4j7znqjqxn2dyq29dmkm"
+sha256 = "0dx69njxvipp5kh6lgpy03yy4vg27fg12qns2xijvwbvvhbhcvg7"
 synopsis = "An interface to level 1, 2 and 3 BLAS routines"
-version = "4.5"
+version = "5.1"
 
 [blob-utils]
 dependencies = ["string-utils", "check-errors"]
@@ -345,9 +345,9 @@ version = "2.13.20191214-0"
 [box]
 dependencies = []
 license = "bsd"
-sha256 = "08bhc1w5m48f6034821xkvsrh1p8qzvr6rg35mlv4c013alvwiq0"
+sha256 = "1nnnb28bkmv3hc19jhvc4mvd56y6wqxd9izwhwx4g9f7jgk9xamb"
 synopsis = "Boxing"
-version = "3.8.1"
+version = "3.9.0"
 
 [breadcrumbs]
 dependencies = ["srfi-1"]
@@ -623,11 +623,11 @@ synopsis = "two continuation interfaces"
 version = "1.2"
 
 [coops-utils]
-dependencies = ["srfi-1", "srfi-13", "check-errors", "coops"]
+dependencies = ["srfi-1", "utf8", "check-errors", "coops"]
 license = "bsd"
-sha256 = "0ln7jp12slbh9vnvqkiqm90lq82477lywjwz22l8xq81rrbv7q6i"
+sha256 = "1q7ra28h88l8ml3ia7llx7y80cbhf8k9hzwsd6l10g1bl98k2im3"
 synopsis = "coops utilities"
-version = "2.3.0"
+version = "2.3.2"
 
 [coops]
 dependencies = ["matchable", "miscmacros", "record-variants", "srfi-1"]
@@ -814,9 +814,9 @@ version = "2.1"
 [dynamic-import]
 dependencies = []
 license = "public-domain"
-sha256 = "17n0z551p7kr83afpjhg3q93q10nlwf7rjc3qmff1g026yhxnvwc"
+sha256 = "1xb22gv5zip4x32qyssiyxlskxz6l8kp54k7i4x8lv88p0y3ybkp"
 synopsis = "Dynamic Import"
-version = "1.0.2"
+version = "1.1.0"
 
 [edn]
 dependencies = ["r7rs", "srfi-69", "srfi-1", "chalk"]
@@ -856,9 +856,9 @@ version = "2.1"
 [endian-port]
 dependencies = ["iset", "endian-blob"]
 license = "gpl-3"
-sha256 = "15lxd1k6c3dxr7hx5gg8x2hd9ss49dc2h8ixm85jkl91bws757rc"
+sha256 = "1y114mm5sa08m1a6n6y8m4rz909rgy57sc1p44041ivajvby9pa5"
 synopsis = "An I/O port that supports different endian formats."
-version = "4.0"
+version = "4.1"
 
 [envsubst]
 dependencies = ["matchable"]
@@ -961,9 +961,9 @@ version = "0.7"
 [fcp]
 dependencies = ["srfi-1", "srfi-18", "srfi-69", "base64", "regex", "matchable"]
 license = "bsd"
-sha256 = "0n44fshsbcngx45kd52mdw6dbimjpayg5xcgil6bki6x30i9y0q9"
+sha256 = "0sgnz1q1c6qwa8kxw95b27dq1g23cyjc1rcm7fscbyywyf00abxp"
 synopsis = "Very basic interface to freenet FCP"
-version = "v0.8"
+version = "v0.9"
 
 [feature-test]
 dependencies = []
@@ -989,9 +989,9 @@ version = "1.5"
 [fmt]
 dependencies = ["srfi-1", "srfi-13", "srfi-69", "utf8"]
 license = "bsd"
-sha256 = "0w04zfkhh8cnns6n0m1s9zh8jn7nvm3h4nzvfzxiih84i6y13yx1"
+sha256 = "13llcgkm9k61ylhzj7ca7al5r8knwcw2b940vnb0xw0jhb6mmcaf"
 synopsis = "Combinator Formatting"
-version = "0.8.11.2"
+version = "0.8.11.3"
 
 [foof-loop]
 dependencies = []
@@ -1094,9 +1094,9 @@ version = "0.2.2"
 [generalized-arrays]
 dependencies = ["r7rs", "srfi-48", "srfi-128", "srfi-133", "srfi-143", "srfi-160", "srfi-253", "transducers"]
 license = "bsd-3"
-sha256 = "17krc7ig1f4wvw41493bpxircxcqlic0y3sj89m7wy9b0qzsd3wf"
+sha256 = "0yzzy553mawvh270zsrfgj4gyhmxjwz0l85i1h9d3hg8rvm8zsgy"
 synopsis = "Provides generalized arrays, intervals, and storage classes for CHICKEN Scheme."
-version = "2.1.0"
+version = "2.1.1"
 
 [generics]
 dependencies = ["simple-cells"]
@@ -1168,6 +1168,13 @@ sha256 = "0mx2lpj4mly86fgnlkv7kw1xmabqkzxmjdahp9p0387v4a8nwzas"
 synopsis = "A compiler for a Scheme-like language targeting the GLSL"
 version = "0.12.2"
 
+[glut]
+dependencies = ["bind"]
+license = "bsd"
+sha256 = "1czd4mfkhq90sy9iaab2zw3nssga0xs1nai4gs5myb32nqkgjycr"
+synopsis = "GLUT bindings"
+version = "1.20"
+
 [gmi]
 dependencies = []
 license = "unlicense"
@@ -1423,9 +1430,9 @@ version = "0.4"
 [ipfs]
 dependencies = ["http-client", "intarweb", "medea", "srfi-1", "srfi-13", "srfi-189", "srfi-197", "uri-common"]
 license = "unlicense"
-sha256 = "0fip6rkpg14xbjg2nk191ib3n4lckn8ynpnvlmb7jwk356b499kz"
+sha256 = "1qi0z6mgvlmvcjam03n6ly6n35crkfhmjpaz1m8rabl4sh2bx1qd"
 synopsis = "IPFS HTTP API for Scheme"
-version = "0.0.18"
+version = "0.0.20"
 
 [irc]
 dependencies = ["matchable", "regex", "srfi-1"]
@@ -1477,11 +1484,11 @@ synopsis = "Parser combinators for JavaScript Object Notation (JSON)."
 version = "7.0"
 
 [json-rpc]
-dependencies = ["r7rs", "srfi-1", "srfi-18", "srfi-69", "srfi-180", "utf8"]
+dependencies = ["r7rs", "srfi-1", "srfi-18", "srfi-69", "srfi-180"]
 license = "mit"
-sha256 = "10f2iw93fhc0vha6axqzd27akh0ys7a6q0vwhpl0jzw4s48h3ss3"
+sha256 = "0sw8i11ynbsn80l94nflqb2j4bp87lq608v4r73i5dx6d72jk7aw"
 synopsis = "A JSON RPC library for R7RS scheme."
-version = "0.4.5a"
+version = "0.5.0"
 
 [json-utils]
 dependencies = ["utf8", "srfi-1", "srfi-69", "vector-lib", "miscmacros", "moremacros"]
@@ -1602,6 +1609,13 @@ sha256 = "07jlsrw0v9d1584zqn6clbyc5qawmibqjnzpn7vb6z65smk4036j"
 synopsis = "Hack that replaces “define” with a version that mutates existing procedures."
 version = "1.1"
 
+[llama]
+dependencies = ["srfi-1", "srfi-4", "srfi-42", "srfi-69", "vector-lib", "blas", "random-mtzig", "endian-blob", "endian-port", "getopt-long"]
+license = "mit"
+sha256 = "07g7b9yp9h1r2zgdaqgzm5vpv77x74n34gij1fbw2l57h9r69yk8"
+synopsis = "Inference with Llama2 model."
+version = "1.2"
+
 [llrb-syntax]
 dependencies = []
 license = "bsd"
@@ -1661,9 +1675,9 @@ version = "3"
 [lsp-server]
 dependencies = ["apropos", "chicken-doc", "json-rpc", "nrepl", "r7rs", "srfi-1", "srfi-18", "srfi-69", "srfi-133", "srfi-180", "uri-generic", "utf8"]
 license = "mit"
-sha256 = "0lphdbydn7ly77i5j0ik3hb5605xyr205w94m38x1b8jfs5av8nx"
+sha256 = "08lgfg2qdk7nyqw8cgcfn5is7gq1g3vlji27m4llm6k4diknikx5"
 synopsis = "LSP Server for CHICKEN."
-version = "0.4.7"
+version = "0.4.8"
 
 [macaw]
 dependencies = []
@@ -1724,9 +1738,9 @@ version = "0.3.1"
 [match-generics]
 dependencies = ["brev-separate", "matchable", "quasiwalk", "srfi-1"]
 license = "bsd-1-clause"
-sha256 = "1js4kq8hp6n8182mzyrs7q7aa6hf9q5y8q3zp2lkplpp862x2sks"
+sha256 = "0vpwsvanjyga1b5jxb9h7bf4rq8nms69lrwphfl1ak1218n23l45"
 synopsis = "matchable generics"
-version = "2.8"
+version = "2.12"
 
 [matchable]
 dependencies = []
@@ -1738,9 +1752,9 @@ version = "1.2"
 [math-utils]
 dependencies = ["memoize", "miscmacros", "srfi-1", "vector-lib"]
 license = "public-domain"
-sha256 = "087ynv9fgzpzhx4k8kbv7qsh1j0izv0pv5cx20c20i20fhh7d5bi"
+sha256 = "1n7kv2bn31ypb4vmqhwg155r7ibng7sfpkm6y14mizvqb54k51c4"
 synopsis = "Miscellaneous math utilities"
-version = "1.7.0"
+version = "1.11.0"
 
 [math]
 dependencies = ["srfi-1", "r6rs-bytevectors", "miscmacros", "srfi-133", "srfi-42"]
@@ -1766,9 +1780,9 @@ version = "0.6rel"
 [md2]
 dependencies = ["message-digest"]
 license = "bsd"
-sha256 = "1dcqr5dh4blrd7dphhjgywdxc93f513pyhw5c086kfcs1aiw7dpb"
+sha256 = "1laxza0p8cnywb7z3x7rkhhm1igcsbz5p8zh0pzshah4y1hj62nh"
 synopsis = "Message Digest 2 algorithm as defined in RFC1319"
-version = "1.3"
+version = "1.4"
 
 [md5]
 dependencies = ["message-digest-primitive"]
@@ -1780,9 +1794,9 @@ version = "4.1.4"
 [mdh]
 dependencies = []
 license = "gpl"
-sha256 = "0xkrjq9ng0rxcxllmn9nvjqilkdgmliwaw9pbrgyqsxdi9s9z7z3"
+sha256 = "010k3i23d3q3mh63ggfxgnsfzcpn681j0jblagv4lbn1zz2np770"
 synopsis = "interface to the MDH database"
-version = "0.2"
+version = "0.3"
 
 [medea]
 dependencies = ["comparse", "srfi-1", "srfi-13", "srfi-14", "srfi-69"]
@@ -1827,11 +1841,11 @@ synopsis = "Message Digest Type"
 version = "4.3.7"
 
 [message-digest-utils]
-dependencies = ["blob-utils", "string-utils", "memory-mapped-files", "message-digest-primitive", "message-digest-type", "check-errors"]
+dependencies = ["blob-utils", "string-utils", "memory-mapped-files", "message-digest-primitive", "message-digest-type", "check-errors", "miscmacros"]
 license = "bsd"
-sha256 = "1c1jqvsm6l2kbf6mbav19fcm167ihyip3ins10c9pbkacizfi94x"
+sha256 = "1g4vvkfmyqs7p55mhlld1vpa9dfyywz387dv80vxjgqr1q11dvig"
 synopsis = "Message Digest Support"
-version = "4.3.9"
+version = "4.4.0"
 
 [message-digest]
 dependencies = ["message-digest-primitive", "message-digest-type", "message-digest-utils"]
@@ -2011,9 +2025,9 @@ version = "5.1.0"
 [number-limits]
 dependencies = []
 license = "bsd"
-sha256 = "1xw11mnvcwqqnjhljbpsn7966w3kqaygr3dcqqv6fkfxgccb811z"
+sha256 = "0cn8ikb474qns94qh2xnpswqljkw6dczrcqlnyf8paj3fiyqqxmj"
 synopsis = "Limit constants for numbers"
-version = "3.0.9"
+version = "3.0.10"
 
 [oauth]
 dependencies = ["srfi-1", "srfi-13", "uri-common", "intarweb", "http-client", "hmac", "sha1", "base64"]
@@ -2039,9 +2053,9 @@ version = "1.3"
 [opengl]
 dependencies = ["bind", "silex"]
 license = "bsd"
-sha256 = "0sd75k8bm68w2c1n1jlb6yn67xsij49wfgvdakpm4aldqpi79cks"
+sha256 = "1b3jasjy0h3zvglnpva0pb307n2qff0c365sk420ya6w53pshhm2"
 synopsis = "OpenGL bindings"
-version = "1.21"
+version = "1.22"
 
 [openssl]
 dependencies = ["srfi-1", "srfi-13", "srfi-18", "address-info"]
@@ -2277,9 +2291,9 @@ version = "3.0"
 [pstk]
 dependencies = ["srfi-1", "srfi-13"]
 license = "bsd"
-sha256 = "075w2kaljy08cx8z78pi3741is1fi63bfsfdy229gkfrbkzl8vpz"
+sha256 = "0mznr8qhnm4ijacy2pxm6xh7vkcrbpycqq07j0zdva88kprd3lhw"
 synopsis = "PS/Tk: Portable Scheme interface to Tk"
-version = "1.4.1"
+version = "1.4.2"
 
 [pthreads]
 dependencies = ["srfi-18"]
@@ -2347,9 +2361,9 @@ version = "0.1.1"
 [r7rs]
 dependencies = ["matchable", "srfi-1", "srfi-13"]
 license = "bsd"
-sha256 = "1mipp3qafsfk4fsldi9qvggzlkby7a7glydhjjf5ifb8w6f4kx8f"
+sha256 = "08bwp24x20x6cgl9nprw5grhxg022kj2hvmlai1908xaza6fpcn7"
 synopsis = "R7RS compatibility"
-version = "1.0.10"
+version = "1.0.12"
 
 [rabbit]
 dependencies = ["srfi-1"]
@@ -2484,12 +2498,19 @@ sha256 = "1pn8igkydivysrlgc1l0c2j1cn3yvsb7ggbpfbrpdkwxb9wm810b"
 synopsis = "basic Scheme48 module syntax"
 version = "0.7"
 
+[s9fes-char-graphics-shapes]
+dependencies = ["srfi-1", "utf8", "record-variants", "s9fes-char-graphics"]
+license = "public-domain"
+sha256 = "08vrla2ansawggz19qa6733lyis0mzzas7kpy3ynypg1c190ji9q"
+synopsis = "Scheme 9 from Empty Space Char Graphics Shapes"
+version = "1.1.1"
+
 [s9fes-char-graphics]
-dependencies = ["srfi-1", "utf8", "format"]
+dependencies = ["srfi-1", "utf8", "format", "record-variants"]
 license = "public-domain"
-sha256 = "0wlrz5c4v12jj014c20l35vcvqc9iplnpfxifca1agm68xhdda9v"
+sha256 = "1fsxh0fni6mlvkfznk2ac21lk9srsphjs02iy1f4r4hyx723nz5q"
 synopsis = "Scheme 9 from Empty Space Char Graphics"
-version = "1.4.3"
+version = "1.16.2"
 
 [salmonella-diff]
 dependencies = ["salmonella", "salmonella-html-report", "srfi-1", "srfi-13", "sxml-transforms"]
@@ -2578,9 +2599,9 @@ version = "0.1"
 [scsh-process]
 dependencies = ["srfi-18", "llrb-tree"]
 license = "bsd"
-sha256 = "1fn99ncj7d4qgj92pmm77mvmar2ki5q8k8qgsi8nfs56xr7gr5lm"
+sha256 = "0i60h7qcn350d5wskvifqgq7h17ybi7jjzpia835689434zk353d"
 synopsis = "A reimplementation for CHICKEN of SCSH's process notation."
-version = "1.6.0"
+version = "1.6.2"
 
 [scss]
 dependencies = ["srfi-1", "matchable"]
@@ -2800,11 +2821,11 @@ synopsis = "The SLIB applicative routines for the arrays library"
 version = "1.1.4"
 
 [slib-charplot]
-dependencies = ["slib-arraymap", "srfi-63", "slib-compat"]
+dependencies = ["utf8", "slib-arraymap", "srfi-63", "slib-compat"]
 license = "artistic"
-sha256 = "0dbcbarn1gcw5pimjlr9nmhllsyfvbc9n5hnl29d5mfyiv0ifqnn"
+sha256 = "1ms4akx76m56ny0p42gzx8nk3fip24kkxg928s9317w7k7nqidih"
 synopsis = "The SLIB character plotting library"
-version = "1.2.4"
+version = "1.3.1"
 
 [slib-compat]
 dependencies = ["srfi-1"]
@@ -2991,9 +3012,9 @@ version = "0.5"
 [srfi-113]
 dependencies = ["r7rs", "srfi-69", "srfi-128"]
 license = "bsd"
-sha256 = "0ripxgwfwizj9mzb04lsbvavvy7qima81cyqm830j59sixj6ldc2"
+sha256 = "1dwik86f7hi3q5ppvnr38y22hkawknrx9yc2fkvynpkc9xjpdv5k"
 synopsis = "SRFI-113: Sets and Bags"
-version = "1.2.0"
+version = "1.2.1"
 
 [srfi-115]
 dependencies = ["srfi-14", "srfi-152"]
@@ -3222,9 +3243,9 @@ version = "1.0.3"
 [srfi-19]
 dependencies = ["srfi-1", "utf8", "srfi-18", "srfi-29", "miscmacros", "locale", "record-variants", "check-errors"]
 license = "bsd"
-sha256 = "0wi2d1966ggig5mv7jzqs5nb87bqc4f176zdphcqghchd7vhhbbj"
+sha256 = "0dpgvnkv0cfiyv33w7zgrb9ycvxz4fmqsabmza5zcwl0939a2zji"
 synopsis = "Time Data Types and Procedures"
-version = "4.10.2"
+version = "4.12.0"
 
 [srfi-193]
 dependencies = []
@@ -3240,6 +3261,13 @@ sha256 = "1h5zyiqxh0zflh622fp151i88xglz12kzrvsakdrcljga3k1s6ww"
 synopsis = "Random data generators"
 version = "1.0.0"
 
+[srfi-195]
+dependencies = ["box"]
+license = "mit"
+sha256 = "1fy3s3bhx91rk3qpiv7s7y3khhpwhqp134fc9684kpkjpkfcg607"
+synopsis = "SRFI 195"
+version = "0.1"
+
 [srfi-196]
 dependencies = ["srfi-1", "srfi-133", "typed-records", "utf8"]
 license = "mit"
@@ -3296,6 +3324,13 @@ sha256 = "0ynasgp03kqd6nhqmcnp4cjf87p3pkjaqi2x860hma79xsslyp8n"
 synopsis = "SRFI 217: Integer Sets"
 version = "0.2"
 
+[srfi-225]
+dependencies = ["r7rs", "srfi-1", "srfi-128", "srfi-69", "srfi-146"]
+license = "mit"
+sha256 = "04pvjngny9ybqsi4q4vs76549zq9ldjld5zh1n838gdbz9gp1hmj"
+synopsis = "Generic Dictionaries"
+version = "1.0.0"
+
 [srfi-227]
 dependencies = ["srfi-1"]
 license = "mit"
@@ -3306,9 +3341,9 @@ version = "1.1"
 [srfi-228]
 dependencies = ["r7rs", "srfi-1", "srfi-128", "srfi-151"]
 license = "mit"
-sha256 = "1psh5ha8r7ryp26pkbv8yvvpy8x6lf5l7607npbjac0k8vr2jwrn"
+sha256 = "1fjjv38678nrnsra7ng16m36m8hrzmj2r2ngddj5xcw78pg1kisk"
 synopsis = "Composing Comparators"
-version = "1.0.0"
+version = "1.0.1"
 
 [srfi-232]
 dependencies = ["srfi-1"]
@@ -3341,9 +3376,9 @@ version = "0.1.0"
 [srfi-259]
 dependencies = ["r7rs", "integer-map"]
 license = "mit"
-sha256 = "1zlblib4k0gz40yazx2nxacspgkgcngsfk1lb5rv8kd0d3l8ckfk"
-synopsis = "Tagged procedures with type safety"
-version = "0.10.0"
+sha256 = "1sf41jkmmakq7l194fn3zjy6hr0bjx37z3ysiym9za6hg199fnq7"
+synopsis = "Tagged procedures with type safety (with SRFI-229 compatability)"
+version = "1.1.1"
 
 [srfi-27]
 dependencies = ["srfi-1", "vector-lib", "timed-resource", "miscmacros", "check-errors"]
@@ -3397,9 +3432,9 @@ version = "1.5"
 [srfi-41]
 dependencies = ["srfi-1", "record-variants", "check-errors"]
 license = "bsd"
-sha256 = "017qpy23mq2h7pd70j5wgq570z29qpnl8fw0j272kr6g5ndhmbbp"
+sha256 = "0nia0iazpkn04hnl4k9m5xlksa9bq85crx07vf76zl8hkw57pjs4"
 synopsis = "SRFI 41 (Streams)"
-version = "2.1.5"
+version = "2.3.2"
 
 [srfi-42]
 dependencies = ["srfi-1", "srfi-13"]
@@ -3478,6 +3513,13 @@ sha256 = "0vi8l6nmbv14mfqqyyck1ayr5xdiiqypr2bcwvawfi6aanfl6xxb"
 synopsis = "SRFI-67: Compare Procedures"
 version = "0.1"
 
+[srfi-69-weak]
+dependencies = []
+license = "bsd"
+sha256 = "1hd7nlj33b1nc55ch0srqd44g7kfbkm48rrags78vpxgd7605ccs"
+synopsis = "SRFI-69/90 hash-table library (w/ weak references)"
+version = "0.4.0"
+
 [srfi-69]
 dependencies = []
 license = "bsd"
@@ -3506,6 +3548,13 @@ sha256 = "0x50wcb0nsi5p355y0kma23y8wbikk3as2wlspwgfmp25g9ld0il"
 synopsis = "SRFI-78: Lightweight testing"
 version = "0.5"
 
+[srfi-90]
+dependencies = ["srfi-69-weak"]
+license = "bsd"
+sha256 = "0jvmdnkqp5sc434il2nd8d521biz7s56w0aqsx7r8y8qfx8jm1k0"
+synopsis = "SRFI-90 hash-table library"
+version = "0.2.0"
+
 [srfi-94]
 dependencies = ["srfi-60"]
 license = "mit"
@@ -3607,9 +3656,9 @@ version = "1.1"
 [string-utils]
 dependencies = ["utf8", "srfi-1", "srfi-13", "srfi-69", "miscmacros", "check-errors"]
 license = "bsd"
-sha256 = "1dns5xcm348qkcry2x2d6mqd0k7xjfi2k4qm3vhnww8qkqaxrn09"
+sha256 = "0x9gsc0xd3m1g9z3v869f5crj3akl6lpd70qjign3q8sn3mz8l1f"
 synopsis = "String Utilities"
-version = "2.7.5"
+version = "2.8.0"
 
 [strse]
 dependencies = ["matchable", "srfi-13", "miscmacros"]
@@ -3775,9 +3824,9 @@ version = "1.0.5"
 [test-utils]
 dependencies = ["test"]
 license = "bsd"
-sha256 = "1pc4q9m64im81l6diay0hy8zwrry4pw56vwgalvs204frfjfg41l"
+sha256 = "0fbhxs81s5y4sfinkipqymhxcw8z5p25ffy9cw9dzf3g82a4gv1w"
 synopsis = "Test Utilities (for test egg)"
-version = "1.2.1"
+version = "1.6.1"
 
 [test]
 dependencies = []
@@ -3796,9 +3845,9 @@ version = "0.1"
 [thread-utils]
 dependencies = ["queues", "srfi-1", "srfi-18", "miscmacros", "moremacros", "record-variants", "check-errors", "synch"]
 license = "bsd"
-sha256 = "0fmdns17m8phk2k9b4kipvywpg0jmcnbkmz9jaipzfsx9a853ax3"
+sha256 = "1ywncpcvd9hxix5vqap9hidwxy4cw2xhmi9qdn70y47q2hmh2zjm"
 synopsis = "Thread Utilities"
-version = "2.2.9"
+version = "2.2.10"
 
 [tiger-hash]
 dependencies = ["message-digest-primitive"]
@@ -3943,9 +3992,9 @@ version = "4.0"
 [unitex-named-chars]
 dependencies = []
 license = "bsd"
-sha256 = "00i7bax8mgw2r8l61iwvircxpynjf2d2yjxlaaa4l4m1mc12bzsv"
+sha256 = "0w295j15c004bx8lkwcqisjwg8fc7xmxgpn5s3l1yhkc9zdr4jd9"
 synopsis = "Unicode & LaTeX Named Chars"
-version = "0.0.4"
+version = "0.0.5"
 
 [unsafe]
 dependencies = []
@@ -4003,6 +4052,13 @@ sha256 = "0iv8z83zdpwxrvjrxjnvflqy5hj4x03ivm3f2dmcf82ylhvx0gd8"
 synopsis = "native chicken uuid library"
 version = "0.1"
 
+[vandusen]
+dependencies = ["irc", "chicken-doc", "regex", "sandbox", "srfi-1", "srfi-13", "srfi-18", "sql-de-lite", "uri-common"]
+license = "bsd"
+sha256 = "0279v7nwwd2zgr9dkpnhpn430lb6byigny3ci0mg30z293iv2fmx"
+synopsis = "A cheeky IRC bot"
+version = "0.15"
+
 [vector-lib]
 dependencies = []
 license = "bsd"
diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
index 28ddfdacf900..2e8f714a5dc1 100644
--- a/pkgs/development/compilers/chicken/5/overrides.nix
+++ b/pkgs/development/compilers/chicken/5/overrides.nix
@@ -114,6 +114,14 @@ in
   gl-utils = addPkgConfig;
   glfw3 = addToBuildInputsWithPkgConfig pkgs.glfw3;
   glls = addPkgConfig;
+  glut =
+    old:
+    (addToCscOptions [
+      "-I${(lib.getDev pkgs.libglut)}/include"
+      "-I${(lib.getDev pkgs.libGL)}/include"
+      "-I${(lib.getDev pkgs.libGLU)}/include"
+    ] old)
+    // (addToBuildInputs pkgs.libglut old);
   iconv = addToBuildInputs (lib.optional stdenv.hostPlatform.isDarwin pkgs.libiconv);
   icu = addToBuildInputsWithPkgConfig pkgs.icu;
   imlib2 = addToBuildInputsWithPkgConfig pkgs.imlib2;
@@ -294,6 +302,8 @@ in
   chicken-doc-admin = broken;
   coops-utils = broken;
   crypt = broken;
+  gemini = broken;
+  gemini-client = broken;
   hypergiant = broken;
   iup = broken;
   kiwi = broken;
@@ -306,6 +316,7 @@ in
   svn-client = broken;
   system = broken;
   tokyocabinet = broken;
+  vandusen = broken;
 
   # mark broken darwin
 
