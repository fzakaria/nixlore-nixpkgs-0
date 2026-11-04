From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: enable structuredAttrs
Date: Wed, 04 Nov 2026 02:42:31 +0000
Message-ID: <582878.r5762473594@nixpkgs.nixlore.dev>
In-Reply-To: <582878@nixpkgs.nixlore.dev>
References: <582878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582878#pullrequestreview-5762473594
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Before hash: sha256-j1RtAHxy09u8Iq6xgj3aXlVIcHM/gMNXOxD9RIXQ3RI=
After hash: sha256-ZD/qOGq/rvhwC6sFD5Q+aRW7PnwOGrv3gfRxzm0fIDE=

Diffoscope
# Comparing `/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/` & `result/`

## Comparing `/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/bin` & `result/bin`

### Comparing `/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/bin/.podman-wrapped` & `result/bin/.podman-wrapped`

#### readelf --wide --notes {}
```diff
@@ -1,15 +1,15 @@
 
 Displaying notes found in: .note.gnu.build-id
   Owner                Data size 	Description
+  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)	    Build ID: 2c4ec9e28f3a7e7b167bd012770a29d6c6780288
-  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)	    Build ID: 12ee3ab206eacaede8bcaa43dc83ddabe88a25b9
 
 Displaying notes found in: .note.go.buildid
   Owner                Data size 	Description
+  Go                   0x00000053	GO BUILDID	   description data: 74 4b 55 56 31 6e 62 41 41 30 76 69 45 79 47 44 37 67 66 53 2f 67 55 62 49 53 4c 70 64 56 5a 4d 5a 35 31 6c 75 46 38 52 6a 2f 77 44 6c 37 5f 6d 33 56 7a 6f 72 73 6e 47 4d 31 4a 52 32 38 2f 51 6d 36 44 4d 7a 55 4c 31 59 49 79 67 38 42 6f 63 4f 4c 6d 
-  Go                   0x00000053	GO BUILDID	   description data: 79 35 30 79 64 6a 56 61 70 52 4d 77 70 36 7a 69 76 57 71 49 2f 67 55 62 49 53 4c 70 64 56 5a 4d 5a 35 31 6c 75 46 38 52 6a 2f 77 44 6c 37 5f 6d 33 56 7a 6f 72 73 6e 47 4d 31 4a 52 32 38 2f 78 57 34 73 75 46 6f 33 4f 62 58 4f 4a 45 72 32 46 77 50 6f 
 
 Displaying notes found in: .note.gnu.property
   Owner                Data size 	Description
   GNU                  0x00000010	NT_GNU_PROPERTY_TYPE_0	      Properties: x86 ISA needed: x86-64-baseline
 
 Displaying notes found in: .note.ABI-tag
   Owner                Data size 	Description
```
#### strings --all --bytes=8 {}
```diff
@@ -1,8 +1,8 @@
+tKUV1nbAA0viEyGD7gfS/gUbISLpdVZMZ51luF8Rj/wDl7_m3VzorsnGM1JR28/Qm6DMzUL1YIyg8BocOLm
-y50ydjVapRMwp6zivWqI/gUbISLpdVZMZ51luF8Rj/wDl7_m3VzorsnGM1JR28/xW4suFo3ObXOJEr2FwPo
 ZZZZ/nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/ld-linux-x86-64.so.2
 __gmon_start__
 gpgme_op_import
 gpgme_get_engine_info
 gpgme_strerror
 gpgme_err_set_errno
 gpgme_engine_check_version
@@ -44842,15 +44842,15 @@
 hij089:;<=@HIJKLMPQRSTUX`abcdehijklmpxyz{|}
 123456>?
  !"#$%&()*+,-.012345689:;<=>
  !"#$%&()*+,-.012345689:;<=>@ABCDEF
  ()*+,-.01234568@ABCDEFHIJKLMNPXYZ[\]^
 `ab()*089:;<=>@ABCDEFHPQRSTUVXYZ[\]^`hijklmnpqrstuvx
  !"#$%&'()*+,-./0123456789:;<=>?
+/nix/store/zx1dvv2866z1a8kkyhi3ngbppar5hrvb-podman-5.8.9/libexec/podman
-/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/libexec/podman
 grpc/binlog/v1/binarylog.proto
 grpc.binarylog.v1
 google/protobuf/duration.proto
 google/protobuf/timestamp.proto"
 GrpcLogEntry
 	timestamp
 .google.protobuf.TimestampR	timestamp
```
#### readelf --wide --decompress --hex-dump=.rodata {}
```diff
@@ -364774,17 +364774,17 @@
   0x01ee1e30 6022f600 00000000 0023f600 00000000 `".......#......
   0x01ee1e40 a023f600 00000000 e023f600 00000000 .#.......#......
   0x01ee1e50 40ac4200 00000000 80c3c101 00000000 @.B.............
   0x01ee1e60 8001d601 00000000 6c20e30e 00000000 ........l ......
   0x01ee1e70 c0bfdf00 00000000 e0bfdf00 00000000 ................
   0x01ee1e80 40c8df00 00000000 c0c9df00 00000000 @...............
   0x01ee1e90 e0cadf00 00000000 80ccdf00 00000000 ................
+  0x01ee1ea0 2f6e6978 2f73746f 72652f7a 78316476 /nix/store/zx1dv
+  0x01ee1eb0 76323836 367a3161 386b6b79 6869336e v2866z1a8kkyhi3n
+  0x01ee1ec0 67627070 61723568 7276622d 706f646d gbppar5hrvb-podm
-  0x01ee1ea0 2f6e6978 2f73746f 72652f6e 6e683470 /nix/store/nnh4p
-  0x01ee1eb0 61793330 646a6c7a 78733872 7a786272 ay30djlzxs8rzxbr
-  0x01ee1ec0 6a6d697a 34367032 37396c2d 706f646d jmiz46p279l-podm
   0x01ee1ed0 616e2d35 2e382e39 2f6c6962 65786563 an-5.8.9/libexec
   0x01ee1ee0 2f706f64 6d616e00 00000000 00000000 /podman.........
   0x01ee1ef0 00000000 00000000 00000000 00000000 ................
   0x01ee1f00 64284200 00000000 9b2c4200 00000000 d(B......,B.....
   0x01ee1f10 93284200 00000000 b3284200 00000000 .(B......(B.....
   0x01ee1f20 9b2c4200 00000000 1a2a4200 00000000 .,B......*B.....
   0x01ee1f30 3b294200 00000000 9e294200 00000000 ;)B......)B.....
```
### Comparing `/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/bin/podman` & `result/bin/podman`

#### strings --all --bytes=8 {}
```diff
@@ -17,18 +17,18 @@
 [A\A]A^A_]1
 %s%s%.*s%s
 asprintf(&val, "%s%s%.*s%s", prefix, sep, n_before, existing_env, existing_prefix + prefix_len)
 asprintf(&val, "%s%s%s", prefix, sep, existing_env)
 setenv(env, val, 1)
 setenv(env, prefix, 1)
 /nix/store/p5cyz8gg08sv72pl4r9lk4yx4kn26bhs-fuse-overlayfs-1.18/bin:/nix/store/3yr53grpp9cfny1ybqsbwd9qgsl9yvlc-util-linux-minimal-2.42.4-bin/bin:/nix/store/f7kbjq8pbvjjdzx10nw81m5vs6ifik4p-iptables-1.8.13/bin:/nix/store/x1pwsbz5cm23hk58b7fcpn3hhg9j7gwh-iproute2-7.2.0/bin:/nix/store/nwhaqj3i1lwvangwrfa3c7xswr3b79n1-nftables-1.1.7/bin
+/nix/store/zx1dvv2866z1a8kkyhi3ngbppar5hrvb-podman-5.8.9/bin/.podman-wrapped
-/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/bin/.podman-wrapped
 # ------------------------------------------------------------------------------------
 # The C-code for this binary wrapper has been generated using the following command:
+makeCWrapper '/nix/store/zx1dvv2866z1a8kkyhi3ngbppar5hrvb-podman-5.8.9/bin/.podman-wrapped' \
-makeCWrapper '/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/bin/.podman-wrapped' \
     --inherit-argv0 \
     --prefix 'PATH' ':' '/nix/store/p5cyz8gg08sv72pl4r9lk4yx4kn26bhs-fuse-overlayfs-1.18/bin:/nix/store/3yr53grpp9cfny1ybqsbwd9qgsl9yvlc-util-linux-minimal-2.42.4-bin/bin:/nix/store/f7kbjq8pbvjjdzx10nw81m5vs6ifik4p-iptables-1.8.13/bin:/nix/store/x1pwsbz5cm23hk58b7fcpn3hhg9j7gwh-iproute2-7.2.0/bin:/nix/store/nwhaqj3i1lwvangwrfa3c7xswr3b79n1-nftables-1.1.7/bin'
 # (Use `nix-shell -p makeBinaryWrapper` to get access to makeCWrapper in your shell)
 # ------------------------------------------------------------------------------------
 GCC: (GNU) 16.2.0
 __abi_tag
 deregister_tm_clones
```
#### readelf --wide --decompress --hex-dump=.rodata {}
```diff
@@ -31,34 +31,34 @@
   0x000021c0 35386237 6663706e 33686867 396a3767 58b7fcpn3hhg9j7g
   0x000021d0 77682d69 70726f75 7465322d 372e322e wh-iproute2-7.2.
   0x000021e0 302f6269 6e3a2f6e 69782f73 746f7265 0/bin:/nix/store
   0x000021f0 2f6e7768 61716a33 69316c77 76616e67 /nwhaqj3i1lwvang
   0x00002200 77726661 33633778 73777233 6237396e wrfa3c7xswr3b79n
   0x00002210 312d6e66 7461626c 65732d31 2e312e37 1-nftables-1.1.7
   0x00002220 2f62696e 003a0050 41544800 2f6e6978 /bin.:.PATH./nix
+  0x00002230 2f73746f 72652f7a 78316476 76323836 /store/zx1dvv286
+  0x00002240 367a3161 386b6b79 6869336e 67627070 6z1a8kkyhi3ngbpp
+  0x00002250 61723568 7276622d 706f646d 616e2d35 ar5hrvb-podman-5
-  0x00002230 2f73746f 72652f6e 6e683470 61793330 /store/nnh4pay30
-  0x00002240 646a6c7a 78733872 7a786272 6a6d697a djlzxs8rzxbrjmiz
-  0x00002250 34367032 37396c2d 706f646d 616e2d35 46p279l-podman-5
   0x00002260 2e382e39 2f62696e 2f2e706f 646d616e .8.9/bin/.podman
   0x00002270 2d777261 70706564 000a0a0a 23202d2d -wrapped....# --
   0x00002280 2d2d2d2d 2d2d2d2d 2d2d2d2d 2d2d2d2d ----------------
   0x00002290 2d2d2d2d 2d2d2d2d 2d2d2d2d 2d2d2d2d ----------------
   0x000022a0 2d2d2d2d 2d2d2d2d 2d2d2d2d 2d2d2d2d ----------------
   0x000022b0 2d2d2d2d 2d2d2d2d 2d2d2d2d 2d2d2d2d ----------------
   0x000022c0 2d2d2d2d 2d2d2d2d 2d2d2d2d 2d2d2d2d ----------------
   0x000022d0 2d2d0a23 20546865 20432d63 6f646520 --.# The C-code 
   0x000022e0 666f7220 74686973 2062696e 61727920 for this binary 
   0x000022f0 77726170 70657220 68617320 6265656e wrapper has been
   0x00002300 2067656e 65726174 65642075 73696e67  generated using
   0x00002310 20746865 20666f6c 6c6f7769 6e672063  the following c
   0x00002320 6f6d6d61 6e643a0a 0a0a6d61 6b654357 ommand:...makeCW
   0x00002330 72617070 65722027 2f6e6978 2f73746f rapper '/nix/sto
+  0x00002340 72652f7a 78316476 76323836 367a3161 re/zx1dvv2866z1a
+  0x00002350 386b6b79 6869336e 67627070 61723568 8kkyhi3ngbppar5h
+  0x00002360 7276622d 706f646d 616e2d35 2e382e39 rvb-podman-5.8.9
-  0x00002340 72652f6e 6e683470 61793330 646a6c7a re/nnh4pay30djlz
-  0x00002350 78733872 7a786272 6a6d697a 34367032 xs8rzxbrjmiz46p2
-  0x00002360 37396c2d 706f646d 616e2d35 2e382e39 79l-podman-5.8.9
   0x00002370 2f62696e 2f2e706f 646d616e 2d777261 /bin/.podman-wra
   0x00002380 70706564 27205c0a 20202020 2d2d696e pped' \.    --in
   0x00002390 68657269 742d6172 67763020 5c0a2020 herit-argv0 \.  
   0x000023a0 20202d2d 70726566 69782027 50415448   --prefix 'PATH
   0x000023b0 2720273a 2720272f 6e69782f 73746f72 ' ':' '/nix/stor
   0x000023c0 652f7035 63797a38 67673038 73763732 e/p5cyz8gg08sv72
   0x000023d0 706c3472 396c6b34 7978346b 6e323662 pl4r9lk4yx4kn26b
```
## Comparing `/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/lib` & `result/lib`

### Comparing `/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/lib/systemd` & `result/lib/systemd`

#### Comparing `/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/lib/systemd/system` & `result/lib/systemd/system`

##### Comparing `/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/lib/systemd/system/podman-auto-update.service` & `result/lib/systemd/system/podman-auto-update.service`
```diff
@@ -2,12 +2,12 @@
 Description=Podman auto-update service
 Documentation=man:podman-auto-update(1)
 Wants=network-online.target
 After=network-online.target
 
 [Service]
 Type=oneshot
+ExecStart=/nix/store/zx1dvv2866z1a8kkyhi3ngbppar5hrvb-podman-5.8.9/bin/podman auto-update
+ExecStartPost=/nix/store/zx1dvv2866z1a8kkyhi3ngbppar5hrvb-podman-5.8.9/bin/podman image prune -f
-ExecStart=/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/bin/podman auto-update
-ExecStartPost=/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/bin/podman image prune -f
 
 [Install]
 WantedBy=default.target
```
##### Comparing `/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/lib/systemd/system/podman-clean-transient.service` & `result/lib/systemd/system/podman-clean-transient.service`
```diff
@@ -11,11 +11,11 @@
 RequiresMountsFor=%t/containers
 Documentation=man:podman-system-prune(1)
 Requires=boot-complete.target
 After=local-fs.target boot-complete.target
 
 [Service]
 Type=oneshot
+ExecStart=/nix/store/zx1dvv2866z1a8kkyhi3ngbppar5hrvb-podman-5.8.9/bin/podman system prune --external
-ExecStart=/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/bin/podman system prune --external
 
 [Install]
 WantedBy=default.target
```
##### Comparing `/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/lib/systemd/system/podman-kube@.service` & `result/lib/systemd/system/podman-kube@.service`
```diff
@@ -4,14 +4,14 @@
 Wants=network-online.target
 After=network-online.target
 RequiresMountsFor=%t/containers
 
 [Service]
 Environment=PODMAN_SYSTEMD_UNIT=%n
 TimeoutStopSec=70
+ExecStart=/nix/store/zx1dvv2866z1a8kkyhi3ngbppar5hrvb-podman-5.8.9/bin/podman kube play --replace --service-container=true %I
+ExecStop=/nix/store/zx1dvv2866z1a8kkyhi3ngbppar5hrvb-podman-5.8.9/bin/podman kube down %I
-ExecStart=/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/bin/podman kube play --replace --service-container=true %I
-ExecStop=/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/bin/podman kube down %I
 Type=notify
 NotifyAccess=all
 
 [Install]
 WantedBy=default.target
```
##### Comparing `/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/lib/systemd/system/podman-restart.service` & `result/lib/systemd/system/podman-restart.service`
```diff
@@ -5,12 +5,12 @@
 Wants=network-online.target
 After=network-online.target
 
 [Service]
 Type=oneshot
 RemainAfterExit=true
 Environment=LOGGING="--log-level=info"
+ExecStart=/nix/store/zx1dvv2866z1a8kkyhi3ngbppar5hrvb-podman-5.8.9/bin/podman $LOGGING start --all --filter should-start-on-boot=true
+ExecStop=/nix/store/zx1dvv2866z1a8kkyhi3ngbppar5hrvb-podman-5.8.9/bin/podman  $LOGGING stop --service --all
-ExecStart=/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/bin/podman $LOGGING start --all --filter should-start-on-boot=true
-ExecStop=/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/bin/podman  $LOGGING stop --service --all
 
 [Install]
 WantedBy=default.target
```
##### Comparing `/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/lib/systemd/system/podman.service` & `result/lib/systemd/system/podman.service`
```diff
@@ -6,11 +6,11 @@
 StartLimitIntervalSec=0
 
 [Service]
 Delegate=true
 Type=exec
 KillMode=process
 Environment=LOGGING="--log-level=info"
+ExecStart=/nix/store/zx1dvv2866z1a8kkyhi3ngbppar5hrvb-podman-5.8.9/bin/podman $LOGGING system service
-ExecStart=/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/bin/podman $LOGGING system service
 
 [Install]
 WantedBy=default.target
```
## Comparing `/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/libexec` & `result/libexec`

### Comparing `/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/libexec/podman` & `result/libexec/podman`

#### Comparing `/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/libexec/podman/quadlet` & `result/libexec/podman/quadlet`

 * *File has been modified after NT_GNU_BUILD_ID has been applied.*

##### readelf --wide --notes {}
```diff
@@ -1,8 +1,8 @@
 
 Displaying notes found in: .note.go.buildid
   Owner                Data size 	Description
-  Go                   0x00000053	GO BUILDID	   description data: 45 7a 43 59 4c 57 59 58 51 50 73 76 36 30 46 46 43 37 48 41 2f 65 55 52 36 38 49 5f 59 65 57 68 58 66 72 73 42 63 55 79 30 2f 4c 7a 46 35 35 46 6d 57 76 51 76 32 42 38 6d 50 6a 70 4b 30 2f 49 62 7a 44 6d 4e 46 31 38 6e 75 38 36 73 70 73 55 50 6c 65 
+  Go                   0x00000053	GO BUILDID	   description data: 75 61 59 5f 58 35 43 71 61 4b 51 37 47 44 4e 4f 35 4a 45 51 2f 65 55 52 36 38 49 5f 59 65 57 68 58 66 72 73 42 63 55 79 30 2f 4c 7a 46 35 35 46 6d 57 76 51 76 32 42 38 6d 50 6a 70 4b 30 2f 51 2d 4d 41 5a 63 43 67 4b 41 73 4d 48 31 30 72 30 5f 69 30 
 
 Displaying notes found in: .note.gnu.build-id
   Owner                Data size 	Description
-  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)	    Build ID: b249cbb38c5dccf8bd2c4f6703cc9d12a60b1f7c
+  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)	    Build ID: f0384fc2d0cc5a194e21f272565796bec7de786f
```
##### strings --all --bytes=8 {}
```diff
@@ -1,8 +1,8 @@
-EzCYLWYXQPsv60FFC7HA/eUR68I_YeWhXfrsBcUy0/LzF55FmWvQv2B8mPjpK0/IbzDmNF18nu86spsUPle
+uaY_X5CqaKQ7GDNO5JEQ/eUR68I_YeWhXfrsBcUy0/LzF55FmWvQv2B8mPjpK0/Q-MAZcCgKAsMH10r0_i0
 /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/ld-linux-x86-64.so.2
 AVAUATSH
 @[A\A]A^]1
 AVAUATSH
 @[A\A]A^]1
 AVAUATSH
 `[A\A]A^]1
@@ -1877,15 +1877,15 @@
 runtime/cgo: 
 call frame too large
 pthread_create failed: %s
 runtime/cgo: bad stack bounds: lo=%p hi=%p
 malloc failed: %s
 pthread_create failed: %s
 runtime/cgo: out of memory in thread_start
-/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/bin
+/nix/store/zx1dvv2866z1a8kkyhi3ngbppar5hrvb-podman-5.8.9/bin
  !"#$%&' !"#$%&'()*+,-./()*+,-./012345670123456789:;<=>?89:;<=>?
  !"#$%&' !"#$%&' !"#$%&'()*
 @@@@    
         @@@@@@@@
 @@@@    
 @@@@    
         @@@@@@@@
```
##### readelf --wide --decompress --hex-dump=.rodata {}
```diff
@@ -16614,17 +16614,17 @@
   0x0054ee30 80ce4100 00000000 c0304b00 00000000 ..A......0K.....
   0x0054ee40 a0304b00 00000000 e0304b00 00000000 .0K......0K.....
   0x0054ee50 9a999999 9999d53f 00000000 006a4841 .......?.....jHA
   0x0054ee60 00000000 65cdcd41 fca9f1d2 4d62503f ....e..A....MbP?
   0x0054ee70 00000000 00408f40 00000000 00000000 .....@.@........
   0x0054ee80 00000000 00000000 00000000 00000000 ................
   0x0054ee90 00000000 00000000 00000000 00000000 ................
-  0x0054eea0 2f6e6978 2f73746f 72652f6e 6e683470 /nix/store/nnh4p
-  0x0054eeb0 61793330 646a6c7a 78733872 7a786272 ay30djlzxs8rzxbr
-  0x0054eec0 6a6d697a 34367032 37396c2d 706f646d jmiz46p279l-podm
+  0x0054eea0 2f6e6978 2f73746f 72652f7a 78316476 /nix/store/zx1dv
+  0x0054eeb0 76323836 367a3161 386b6b79 6869336e v2866z1a8kkyhi3n
+  0x0054eec0 67627070 61723568 7276622d 706f646d gbppar5hrvb-podm
   0x0054eed0 616e2d35 2e382e39 2f62696e 00000000 an-5.8.9/bin....
   0x0054eee0 00010203 04050607 00010203 04050607 ................
   0x0054eef0 08090a0b 0c0d0e0f 08090a0b 0c0d0e0f ................
   0x0054ef00 10111213 14151617 10111213 14151617 ................
   0x0054ef10 18191a1b 1c1d1e1f 18191a1b 1c1d1e1f ................
   0x0054ef20 08080404 02020101 80804040 20201010 ..........@@  ..
   0x0054ef30 08080404 02020101 80804040 20201010 ..........@@  ..
```
## Comparing `/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/share` & `result/share`

### Comparing `/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/share/systemd` & `result/share/systemd`

#### Comparing `/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/share/systemd/user` & `result/share/systemd/user`

##### Comparing `/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/share/systemd/user/podman-auto-update.service` & `result/share/systemd/user/podman-auto-update.service`
```diff
@@ -2,12 +2,12 @@
 Description=Podman auto-update service
 Documentation=man:podman-auto-update(1)
 Wants=network-online.target
 After=network-online.target
 
 [Service]
 Type=oneshot
+ExecStart=/nix/store/zx1dvv2866z1a8kkyhi3ngbppar5hrvb-podman-5.8.9/bin/podman auto-update
+ExecStartPost=/nix/store/zx1dvv2866z1a8kkyhi3ngbppar5hrvb-podman-5.8.9/bin/podman image prune -f
-ExecStart=/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/bin/podman auto-update
-ExecStartPost=/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/bin/podman image prune -f
 
 [Install]
 WantedBy=default.target
```
##### Comparing `/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/share/systemd/user/podman-clean-transient.service` & `result/share/systemd/user/podman-clean-transient.service`
```diff
@@ -9,11 +9,11 @@
 [Unit]
 Description=Clean up podman transient data
 RequiresMountsFor=%t/containers
 Documentation=man:podman-system-prune(1)
 
 [Service]
 Type=oneshot
+ExecStart=/nix/store/zx1dvv2866z1a8kkyhi3ngbppar5hrvb-podman-5.8.9/bin/podman system prune --external
-ExecStart=/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/bin/podman system prune --external
 
 [Install]
 WantedBy=default.target
```
##### Comparing `/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/share/systemd/user/podman-kube@.service` & `result/share/systemd/user/podman-kube@.service`
```diff
@@ -4,14 +4,14 @@
 Wants=network-online.target
 After=network-online.target
 RequiresMountsFor=%t/containers
 
 [Service]
 Environment=PODMAN_SYSTEMD_UNIT=%n
 TimeoutStopSec=70
+ExecStart=/nix/store/zx1dvv2866z1a8kkyhi3ngbppar5hrvb-podman-5.8.9/bin/podman kube play --replace --service-container=true %I
+ExecStop=/nix/store/zx1dvv2866z1a8kkyhi3ngbppar5hrvb-podman-5.8.9/bin/podman kube down %I
-ExecStart=/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/bin/podman kube play --replace --service-container=true %I
-ExecStop=/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/bin/podman kube down %I
 Type=notify
 NotifyAccess=all
 
 [Install]
 WantedBy=default.target
```
##### Comparing `/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/share/systemd/user/podman-restart.service` & `result/share/systemd/user/podman-restart.service`
```diff
@@ -5,12 +5,12 @@
 Wants=network-online.target
 After=network-online.target
 
 [Service]
 Type=oneshot
 RemainAfterExit=true
 Environment=LOGGING="--log-level=info"
+ExecStart=/nix/store/zx1dvv2866z1a8kkyhi3ngbppar5hrvb-podman-5.8.9/bin/podman $LOGGING start --all --filter should-start-on-boot=true
+ExecStop=/nix/store/zx1dvv2866z1a8kkyhi3ngbppar5hrvb-podman-5.8.9/bin/podman  $LOGGING stop --service --all
-ExecStart=/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/bin/podman $LOGGING start --all --filter should-start-on-boot=true
-ExecStop=/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/bin/podman  $LOGGING stop --service --all
 
 [Install]
 WantedBy=default.target
```
##### Comparing `/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/share/systemd/user/podman.service` & `result/share/systemd/user/podman.service`
```diff
@@ -6,11 +6,11 @@
 StartLimitIntervalSec=0
 
 [Service]
 Delegate=true
 Type=exec
 KillMode=process
 Environment=LOGGING="--log-level=info"
+ExecStart=/nix/store/zx1dvv2866z1a8kkyhi3ngbppar5hrvb-podman-5.8.9/bin/podman $LOGGING system service
-ExecStart=/nix/store/nnh4pay30djlzxs8rzxbrjmiz46p279l-podman-5.8.9/bin/podman $LOGGING system service
 
 [Install]
 WantedBy=default.target
```
tl;dr;: store path & build-id, as the author said.

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>
