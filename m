From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.mkCoqDerivation: add support for `release.<version>.hash` and deprecate in-tree use of `builtins.fetchTarball`
Date: Mon, 25 Aug 2025 13:20:44 +0000
Message-ID: <436779.patch.fb8711debc11@nixpkgs.nixlore.dev>
In-Reply-To: <436779@nixpkgs.nixlore.dev>
References: <436779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436779/commits/fb8711debc1130367b1e508483d42f1d539b4210
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/342399:
Coq's documentation changed from `sha256` to `hash`
while build-support implementation only supports `sha256`.

This PR:

- add deprecation warning if `sha256` is used (plan to remove in 26.05)
- add deprecation warning if `builtins.fetchTarball` is used (plan to remove in 26.05)
- fixes immediate eval errors caused by this migration
- update Coq and rocq-core to use `hash` and convert old hash formatting
---
 .../science/logic/coq/default.nix             | 74 +++++++++----------
 .../science/logic/rocq-core/default.nix       |  4 +-
 pkgs/build-support/coq/meta-fetch/default.nix | 59 +++++++++++----
 .../coq-modules/ElmExtraction/default.nix     |  4 +-
 .../coq-modules/RustExtraction/default.nix    |  4 +-
 .../coq-modules/addition-chains/default.nix   |  6 +-
 .../coq-modules/metalib/default.nix           |  4 +-
 7 files changed, 92 insertions(+), 63 deletions(-)

diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
index 65e97f22ab4d..4a0b3cc5d5d4 100644
--- a/pkgs/applications/science/logic/coq/default.nix
+++ b/pkgs/applications/science/logic/coq/default.nix
@@ -34,43 +34,43 @@ let
   lib = import ../../../../build-support/coq/extra-lib.nix { inherit (args) lib; };
 
   release = {
-    "8.7.0".sha256 = "1h18b7xpnx3ix9vsi5fx4zdcbxy7bhra7gd5c5yzxmk53cgf1p9m";
-    "8.7.1".sha256 = "0gjn59jkbxwrihk8fx9d823wjyjh5m9gvj9l31nv6z6bcqhgdqi8";
-    "8.7.2".sha256 = "0a0657xby8wdq4aqb2xsxp3n7pmc2w4yxjmrb2l4kccs1aqvaj4w";
-    "8.8.0".sha256 = "13a4fka22hdxsjk11mgjb9ffzplfxyxp1sg5v1c8nk1grxlscgw8";
-    "8.8.1".sha256 = "1hlf58gwazywbmfa48219amid38vqdl94yz21i11b4map6jfwhbk";
-    "8.8.2".sha256 = "1lip3xja924dm6qblisk1bk0x8ai24s5xxqxphbdxj6djglj68fd";
-    "8.9.0".sha256 = "1dkgdjc4n1m15m1p724hhi5cyxpqbjw6rxc5na6fl3v4qjjfnizh";
-    "8.9.1".sha256 = "1xrq6mkhpq994bncmnijf8jwmwn961kkpl4mwwlv7j3dgnysrcv2";
-    "8.10.0".sha256 = "138jw94wp4mg5dgjc2asn8ng09ayz1mxdznq342n0m469j803gzg";
-    "8.10.1".sha256 = "072v2zkjzf7gj48137wpr3c9j0hg9pdhlr5l8jrgrwynld8fp7i4";
-    "8.10.2".sha256 = "0znxmpy71bfw0p6x47i82jf5k7v41zbz9bdpn901ysn3ir8l3wrz";
-    "8.11.0".sha256 = "1rfdic6mp7acx2zfwz7ziqk12g95bl9nyj68z4n20a5bcjv2pxpn";
-    "8.11.1".sha256 = "0qriy9dy36dajsv5qmli8gd6v55mah02ya334nw49ky19v7518m0";
-    "8.11.2".sha256 = "0f77ccyxdgbf1nrj5fa8qvrk1cyfy06fv8gj9kzfvlcgn0cf48sa";
-    "8.12.0".sha256 = "18dc7k0piv6v064zgdadpw6mkkxk7j663hb3svgj5236fihjr0cz";
-    "8.12.1".sha256 = "1rkcyjjrzcqw9xk93hsq0vvji4f8r5iq0f739mghk60bghkpnb7q";
-    "8.12.2".sha256 = "18gscfm039pqhq4msq01nraig5dm9ab98bjca94zldf8jvdv0x2n";
-    "8.13.0".sha256 = "1l2c63vskp8kiyxiyi5rpgbmnv67ysn3y4lybd6nj0li5llibifi";
-    "8.13.1".sha256 = "15drjcqhsgwqnv02bbidyhk316ypyhz1pxfz2gwsalci9svhkz0v";
-    "8.13.2".sha256 = "14d4alp35hngvga9m7cfp5d1nl62xdj0nm4811f2jjblk86gxxk4";
-    "8.14.0".sha256 = "0yxjx9kq9bfpk31dc1c6a0pz0827fz7jmrcwwd4n7dc07yi0arq8";
-    "8.14.1".sha256 = "0xdqiabgm4lrm6d7lw544zd8xwb1cdcavsxvwwlqq6yid2rl2yli";
-    "8.15.0".sha256 = "sha256:0q7jl3bn0d1v9cwdkxykw4frccww6wbh1p8hdrfqw489mkxmh5jh";
-    "8.15.1".sha256 = "sha256:1janvmnk3czimp0j5qmnfwx6509vhpjc2q7lcza1bc6dm6kn8n42";
-    "8.15.2".sha256 = "sha256:0qibbvzrhsvs6w3zpkhyclndp29jnr6bs9i5skjlpp431jdjjfqd";
-    "8.16.0".sha256 = "sha256-3V6kL9j2rn5FHBxq1mtmWWTZS9X5cAyvtUsS6DaM+is=";
-    "8.16.1".sha256 = "sha256-n7830+zfZeyYHEOGdUo57bH6bb2/SZs8zv8xJhV+iAc=";
-    "8.17.0".sha256 = "sha256-TGwm7S6+vkeZ8cidvp8pkiAd9tk008jvvPvYgfEOXhM=";
-    "8.17.1".sha256 = "sha256-x+RwkbxMg9aR0L3WSCtpIz8jwA5cJA4tXAtHMZb20y4=";
-    "8.18.0".sha256 = "sha256-WhiBs4nzPHQ0R24xAdM49kmxSCPOxiOVMA1iiMYunz4=";
-    "8.19.0".sha256 = "sha256-ixsYCvCXpBHqJ71hLQklphlwoOO3i/6w2PJjllKqf9k=";
-    "8.19.1".sha256 = "sha256-kmZ8Uk8jpzjOd67aAPp3C+vU2oNaBw9pr7+Uixcgg94=";
-    "8.19.2".sha256 = "sha256-q+i07JsMZp83Gqav6v1jxsgPLN7sPvp5/oszVnavmz0=";
-    "8.20.0".sha256 = "sha256-WFpZlA6CzFVAruPhWcHQI7VOBVhrGLdFzWrHW0DTSl0=";
-    "8.20.1".sha256 = "sha256-nRaLODPG4E3gUDzGrCK40vhl4+VhPyd+/fXFK/HC3Ig=";
-    "9.0.0".sha256 = "sha256-GRwYSvrJGiPD+I82gLOgotb+8Ra5xHZUJGcNwxWqZkU=";
-    "9.1+rc1".sha256 = "sha256-GShKHQ9EdvyNe9WlkzF6KLYybc5dPeVrh4bpkVy6pY4=";
+    "8.7.0".hash = "sha256-Nd3gHhtl1v59YaW9ozJcx/fF2ifdlah36nF0e/tZKMA=";
+    "8.7.1".hash = "sha256-KOL2IGbLfLNtGDTJ/VItUHrJh0AtdYcmjJn3NWUqVj4=";
+    "8.7.2".hash = "sha256-nEi1sQqasUmoWLnK7gkXrN5jx+26i4UVwY0jv/opBig=";
+    "8.8.0".hash = "sha256-iD+mac8vTItY2OXpcLvvjt7vXFry1RCm1L1BIdR0RI0=";
+    "8.8.1".hash = "sha256-c0HupLmqkhVCDOJ7kmjDG40Wq0pBIKJcXdx/xR8qjsI=";
+    "8.8.2".hash = "sha256-zSEj6ZPNyN4WvB33XjQRUaEO5gpTR7qwqY2IpGQfN9I=";
+    "8.9.0".hash = "sha256-8EfrpMRkD+qMsoX1bLhc+HbPSoSQiHNDLaEGS5hsb7Y=";
+    "8.9.1".hash = "sha256-YrOsvX1tyLMp55XQO2cwyfLKJXIy2srsIinhC2c1OPc=";
+    "8.10.0".hash = "sha256-778BkEyGVGAFGdj+1mv4XiXwLLJaCSZfK6+Sy0niEo0=";
+    "8.10.1".hash = "sha256-JJ7rUKPW8/yyRLRkCttNDwKZ2MiXnxEQke+4L+cXWxw=";
+    "8.10.2".hash = "sha256-P/NBUY7Dah9Asret9NcPZJ9ZnBQoHtLNBdytcPyt3X4=";
+    "8.11.0".hash = "sha256-9vYrtmSrKCAs+chIbxNdJT0RJo7/fO6+6EydWw2LzeU=";
+    "8.11.1".hash = "sha256-oKJQzk7Bz0S4JWMoLwBUtZRt2kORVly2lqqZ4VvyMWM=";
+    "8.11.2".hash = "sha256-SiPiGLCP0e3+TPKh7QzwzrMw88ZIuSKzDW691j1j5zg=";
+    "8.12.0".hash = "sha256-n4EsYXRmiCLf1mPBYYw8s89ZDb9NtfeJAdvseME8rKE=";
+    "8.12.1".hash = "sha256-+Cx7J3wLmAlfTeM4gGPJyJEo9wZYw5FmTxyzn6X0bOY=";
+    "8.12.2".hash = "sha256-VnSw25bINfpJUkwulJZKtZUXVbYBYF0JhvimAapj+qE=";
+    "8.13.0".hash = "sha256-0cUVKS2RAmlNW54SP6z2x2xb17u5RB+7jxPdqfcwTNA=";
+    "8.13.1".hash = "sha256-G/wJt06RUaX5E9/1Gz7015swJvQtriXAtpg/DTGTuZU=";
+    "8.13.2".hash = "sha256-ZPb+DJp0SSlcCIhUC2TrwlAbWrmOnZrU28/CMi5VpJE=";
+    "8.14.0".hash = "sha256-CGcFoj+AtWNJ45zlKs93RyDwL1CGBdbCmNethGfqsns=";
+    "8.14.1".hash = "sha256-kXpBs2jRG4wp57vrrVhjYfGO2iekcHqaqZmS+paKuHU=";
+    "8.15.0".hash = "sha256-UBZY+6wJEY5dbhDdABc3nDOWHeHT99k4Szs0YNeg8mA=";
+    "8.15.1".hash = "sha256-glhkp6nNsBXUZ/RgweSFO4FiOne24iLBrfGzMW3dVsk=";
+    "8.15.2".hash = "sha256-DTspmwyD3Evl1CUmvUy2MonbLGUezvsHN3prmP9eK2I=";
+    "8.16.0".hash = "sha256-3V6kL9j2rn5FHBxq1mtmWWTZS9X5cAyvtUsS6DaM+is=";
+    "8.16.1".hash = "sha256-n7830+zfZeyYHEOGdUo57bH6bb2/SZs8zv8xJhV+iAc=";
+    "8.17.0".hash = "sha256-TGwm7S6+vkeZ8cidvp8pkiAd9tk008jvvPvYgfEOXhM=";
+    "8.17.1".hash = "sha256-x+RwkbxMg9aR0L3WSCtpIz8jwA5cJA4tXAtHMZb20y4=";
+    "8.18.0".hash = "sha256-WhiBs4nzPHQ0R24xAdM49kmxSCPOxiOVMA1iiMYunz4=";
+    "8.19.0".hash = "sha256-ixsYCvCXpBHqJ71hLQklphlwoOO3i/6w2PJjllKqf9k=";
+    "8.19.1".hash = "sha256-kmZ8Uk8jpzjOd67aAPp3C+vU2oNaBw9pr7+Uixcgg94=";
+    "8.19.2".hash = "sha256-q+i07JsMZp83Gqav6v1jxsgPLN7sPvp5/oszVnavmz0=";
+    "8.20.0".hash = "sha256-WFpZlA6CzFVAruPhWcHQI7VOBVhrGLdFzWrHW0DTSl0=";
+    "8.20.1".hash = "sha256-nRaLODPG4E3gUDzGrCK40vhl4+VhPyd+/fXFK/HC3Ig=";
+    "9.0.0".hash = "sha256-GRwYSvrJGiPD+I82gLOgotb+8Ra5xHZUJGcNwxWqZkU=";
+    "9.1+rc1".hash = "sha256-GShKHQ9EdvyNe9WlkzF6KLYybc5dPeVrh4bpkVy6pY4=";
   };
   releaseRev = v: "V${v}";
   fetched =
diff --git a/pkgs/applications/science/logic/rocq-core/default.nix b/pkgs/applications/science/logic/rocq-core/default.nix
index 920c6a9613b7..e1039e6e8371 100644
--- a/pkgs/applications/science/logic/rocq-core/default.nix
+++ b/pkgs/applications/science/logic/rocq-core/default.nix
@@ -22,8 +22,8 @@ let
   lib = import ../../../../build-support/rocq/extra-lib.nix { inherit (args) lib; };
 
   release = {
-    "9.0.0".sha256 = "sha256-GRwYSvrJGiPD+I82gLOgotb+8Ra5xHZUJGcNwxWqZkU=";
-    "9.1+rc1".sha256 = "sha256-GShKHQ9EdvyNe9WlkzF6KLYybc5dPeVrh4bpkVy6pY4=";
+    "9.0.0".hash = "sha256-GRwYSvrJGiPD+I82gLOgotb+8Ra5xHZUJGcNwxWqZkU=";
+    "9.1+rc1".hash = "sha256-GShKHQ9EdvyNe9WlkzF6KLYybc5dPeVrh4bpkVy6pY4=";
   };
   releaseRev = v: "V${v}";
   fetched =
diff --git a/pkgs/build-support/coq/meta-fetch/default.nix b/pkgs/build-support/coq/meta-fetch/default.nix
index 84819993c48a..6fa18b305af6 100644
--- a/pkgs/build-support/coq/meta-fetch/default.nix
+++ b/pkgs/build-support/coq/meta-fetch/default.nix
@@ -12,7 +12,7 @@ let
 
   inherit (lib)
     attrNames
-    fakeSha256
+    fakeHash
     filter
     findFirst
     head
@@ -29,6 +29,8 @@ let
     switch-if
     versionOlder
     versions
+    warn
+    warnIf
     ;
 
   inherit (lib.strings) match split;
@@ -40,7 +42,7 @@ let
       repo,
       rev,
       name ? "source",
-      sha256 ? null,
+      hash ? null, # hash set to null to fetch arbitrary Rocq versions (only used downstreams)
       artifact ? null,
       ...
     }@args:
@@ -57,7 +59,7 @@ let
               };
             }
             {
-              cond = args ? sha256;
+              cond = hash != null;
               out = {
                 ext = "zip";
                 fmt = "zip";
@@ -68,7 +70,9 @@ let
           {
             ext = "tar.gz";
             fmt = "tarball";
-            fetchfun = builtins.fetchTarball;
+            fetchfun = warn ''
+              You are using `builtins.fetchTarball` as fetcher for ${owner}/${repo}, this is deprecated and will be removed in the 26.05 release. If you are a downstream user and what a similar solution, consider using `builtins.fetchTarball` in your own source tree and pass the fetched absolute path to Rocq meta-fetch helper.
+            '' builtins.fetchTarball;
           };
     in
     with kind;
@@ -96,13 +100,23 @@ let
           out = "https://www.mpi-sws.org/~${owner}/${repo}/download/${repo}-${rev}.${ext}";
         }
       ] (throw "meta-fetch: no fetcher found for domain ${domain} on ${rev}");
-      fetch = x: fetchfun (if args ? sha256 then (x // { inherit sha256; }) else x);
+      # the sha256 here is only for builtins.fetchTarball backward compatibility
+      fetch =
+        x:
+        fetchfun (
+          if !(isNull hash) then
+            (x // { inherit hash; })
+          else if (isNull hash && args ? sha256) then
+            (x // { inherit sha256; })
+          else
+            x
+        );
     in
     fetch { inherit url; };
 in
 {
   fetcher ? default-fetcher,
-  location,
+  location, # contains name, owner, repo, domain, etc.
   release ? { },
   releaseRev ? (v: v),
   releaseArtifact ? (v: null),
@@ -118,9 +132,10 @@ let
   isShortVersion = x: shortVersion x != null;
   isPathString = x: isString x && match "^/.*" x != null && pathExists x;
 in
-arg:
+arg: # fetcher args
 switch arg [
   {
+    # if null, mark as broken
     case = isNull;
     out = {
       version = "broken";
@@ -129,6 +144,7 @@ switch arg [
     };
   }
   {
+    # use absolute path as source directly
     case = isPathString;
     out = {
       version = "dev";
@@ -136,14 +152,26 @@ switch arg [
     };
   }
   {
+    # (most common) use release info and pass to user defined fetcher or default fetcher
     case = pred.union isVersion isShortVersion;
     out =
       let
         v = if isVersion arg then arg else shortVersion arg;
-        given-sha256 = release.${v}.sha256 or "";
-        sha256 = if given-sha256 == "" then fakeSha256 else given-sha256;
+        hash = switch-if [
+          {
+            cond = release.${v} ? hash && release.${v}.hash != "";
+            out = release.${v}.hash;
+          }
+          {
+            cond =
+              warnIf (release.${v} ? sha256) ''
+                When building ${location.owner}/${location.repo}, Rocq's default fetcher now uses `hash` instead of `sha256` (deprecated). Support for `sha256` will be removed in 26.05 release.
+              '' release.${v}.sha256 != "";
+            out = release.${v}.sha256;
+          }
+        ] fakeHash;
         rv = release.${v} // {
-          inherit sha256;
+          inherit hash;
         };
       in
       {
@@ -160,29 +188,30 @@ switch arg [
       };
   }
   {
+    # DEPRECATED (downstream only): use builtins.fetchTarball to fetch arbitrary Rocq versions
     case = isString;
     out =
       let
         splitted = filter isString (split ":" arg);
         rev = last splitted;
-        has-owner = length splitted > 1;
+        hasOwner = length splitted > 1;
         version = "dev";
       in
       {
         inherit version;
-        src = fetcher (
-          location // { inherit rev; } // (optionalAttrs has-owner { owner = head splitted; })
-        );
+        src = fetcher (location // { inherit rev; } // (optionalAttrs hasOwner { owner = head splitted; }));
       };
   }
   {
+    # use user defined fetcher with given attrs
     case = isAttrs;
     out = {
       version = arg.version or "dev";
-      src = (arg.fetcher or fetcher) (location // (arg.location or { }));
+      src = (arg.fetcher or fetcher) (arg.location or { });
     };
   }
   {
+    # make aribitrary path available as source
     case = isPath;
     out = {
       version = "dev";
diff --git a/pkgs/development/coq-modules/ElmExtraction/default.nix b/pkgs/development/coq-modules/ElmExtraction/default.nix
index eae09a6ab10b..aa6ca2b8d089 100644
--- a/pkgs/development/coq-modules/ElmExtraction/default.nix
+++ b/pkgs/development/coq-modules/ElmExtraction/default.nix
@@ -36,8 +36,8 @@ mkCoqDerivation {
       ]
       null;
 
-  release."0.1.0".sha256 = "EWjubBHsxAl2HuRAfJI3B9qzP2mj89eh0CUc8y7/7Ds=";
-  release."0.1.1".sha256 = "SDSyXqtOQlW9m9yH8OC909fsC/ePhKkSiY+BoQE76vk=";
+  release."0.1.0".hash = "sha256-EWjubBHsxAl2HuRAfJI3B9qzP2mj89eh0CUc8y7/7Ds=";
+  release."0.1.1".hash = "sha256-SDSyXqtOQlW9m9yH8OC909fsC/ePhKkSiY+BoQE76vk=";
 
   releaseRev = v: "v${v}";
 
diff --git a/pkgs/development/coq-modules/RustExtraction/default.nix b/pkgs/development/coq-modules/RustExtraction/default.nix
index fb115d6f56ca..cfc0b5562510 100644
--- a/pkgs/development/coq-modules/RustExtraction/default.nix
+++ b/pkgs/development/coq-modules/RustExtraction/default.nix
@@ -37,8 +37,8 @@ mkCoqDerivation {
       ]
       null;
 
-  release."0.1.0".sha256 = "+Of/DP2Vjsa7ASKswjlvqqhcmDhC9WrozridedNZQkY=";
-  release."0.1.1".sha256 = "CPZ5J9knJ1aYoQ7RQN8YFSpxqJXjgQaxIA4F8G6X4tM=";
+  release."0.1.0".hash = "sha256-+Of/DP2Vjsa7ASKswjlvqqhcmDhC9WrozridedNZQkY=";
+  release."0.1.1".hash = "sha256-CPZ5J9knJ1aYoQ7RQN8YFSpxqJXjgQaxIA4F8G6X4tM=";
 
   releaseRev = v: "v${v}";
 
diff --git a/pkgs/development/coq-modules/addition-chains/default.nix b/pkgs/development/coq-modules/addition-chains/default.nix
index 95d247f108fe..d0f5eaa72893 100644
--- a/pkgs/development/coq-modules/addition-chains/default.nix
+++ b/pkgs/development/coq-modules/addition-chains/default.nix
@@ -13,9 +13,9 @@ mkCoqDerivation {
   pname = "addition-chains";
   repo = "hydra-battles";
 
-  release."0.4".sha256 = "1f7pc4w3kir4c9p0fjx5l77401bx12y72nmqxrqs3qqd3iynvqlp";
-  release."0.5".sha256 = "121pcbn6v59l0c165ha9n00whbddpy11npx2y9cn7g879sfk2nqk";
-  release."0.6".sha256 = "1dri4sisa7mhclf8w4kw7ixs5zxm8xyjr034r1377p96rdk3jj0j";
+  release."0.4".hash = "sha256-l+JtfRwN46Fx7rhacbwIfQVAzqGlSwduYiTHOThh97g=";
+  release."0.5".hash = "sha256-E1sxnU4HvWNZ8qJfG4K/rS3IAbBJwWICAzSVbexiN4g=";
+  release."0.6".hash = "sha256-Ekg5Zssm3XNGyGSALH1Htf+iezx8Eo4cZbAepaMmMbc=";
   releaseRev = (v: "v${v}");
 
   inherit version;
diff --git a/pkgs/development/coq-modules/metalib/default.nix b/pkgs/development/coq-modules/metalib/default.nix
index a8a889e999b8..a47de536bba5 100644
--- a/pkgs/development/coq-modules/metalib/default.nix
+++ b/pkgs/development/coq-modules/metalib/default.nix
@@ -22,8 +22,8 @@
       }
     ] null;
   releaseRev = v: "coq${v}";
-  release."8.15".sha256 = "0wbp058zwa4bkdjj38aysy2g1avf9nrh8q23a3dil0q00qczi616";
-  release."8.10".sha256 = "0wbypc05d2lqfm9qaw98ynr5yc1p0ipsvyc3bh1rk9nz7zwirmjs";
+  release."8.15".hash = "sha256-Jpj4GQYAAxrbUENgBLNNbqvwhNdeoSFlm4so/lEBd3E=";
+  release."8.10".hash = "sha256-WtYc+T/fppkDXIP5rW8ENzBfsvUocYVTdZiKVgC7fnE=";
 
   meta = with lib; {
     license = licenses.mit;
