From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chickenPackages.chickenEggs: update
Date: Sun, 09 Aug 2026 18:17:29 +0000
Message-ID: <550864.patch.1b5c649e6f32@nixpkgs.nixlore.dev>
In-Reply-To: <550864@nixpkgs.nixlore.dev>
References: <550864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550864/commits/1b5c649e6f32b4649eba07c7e27848064d2309b9
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/chicken/4/eggDerivation.nix     |   6 +-
 .../development/compilers/chicken/5/deps.toml | 266 ++++++++-----
 .../compilers/chicken/5/overrides.nix         |  38 +-
 .../development/compilers/chicken/6/deps.toml | 362 ++++++++++++++++--
 .../compilers/chicken/6/overrides.nix         |  29 ++
 .../chicken/common/eggDerivation.nix          |   6 +-
 6 files changed, 562 insertions(+), 145 deletions(-)

diff --git a/pkgs/development/compilers/chicken/4/eggDerivation.nix b/pkgs/development/compilers/chicken/4/eggDerivation.nix
index a4eb19b8a927..8e6a98020f4c 100644
--- a/pkgs/development/compilers/chicken/4/eggDerivation.nix
+++ b/pkgs/development/compilers/chicken/4/eggDerivation.nix
@@ -51,10 +51,10 @@ stdenv.mkDerivation (
       runHook postInstall
     '';
 
-    meta = {
+    meta = (args.meta or { }) // {
       inherit (chicken.meta) platforms;
-    }
-    // args.meta or { };
+      maintainers = lib.lists.unique ((args.meta.maintainers or [ ]) ++ chicken.meta.maintainers);
+    };
   }
   // (removeAttrs args [
     "name"
diff --git a/pkgs/development/compilers/chicken/5/deps.toml b/pkgs/development/compilers/chicken/5/deps.toml
index 5a6d3d7ff2ec..2ceb658e8e15 100644
--- a/pkgs/development/compilers/chicken/5/deps.toml
+++ b/pkgs/development/compilers/chicken/5/deps.toml
@@ -132,6 +132,20 @@ sha256 = "0knkg31d4dq9a8rq9g3ycmj0z6j9l7zp93qa9cnqc8ixd6jsymkm"
 synopsis = "Command-line argument handling, on top of SRFI 37"
 version = "1.6.2"
 
+[array-morphisms-blas]
+dependencies = ["srfi-4", "blas", "array-morphisms"]
+license = "lgpl-3"
+sha256 = "0vcf0x7xc89r9zfjg2lvpq1801adrkb3a3fm4k2gp30w4szzx03n"
+synopsis = "System-BLAS-based backend for array-morphisms."
+version = "1.0"
+
+[array-morphisms]
+dependencies = ["srfi-1", "srfi-4", "srfi-69", "datatype", "matchable", "random-mtzig"]
+license = "lgpl-3"
+sha256 = "09fdywwzqb94kgzc1mjpraij3rqsh6imp0h79rx4ndnkm847jy5v"
+synopsis = "Structure-preserving transformations between arrays."
+version = "1.1"
+
 [arrays]
 dependencies = []
 license = "bsd"
@@ -198,9 +212,9 @@ version = "0.7.0"
 [awful-sse]
 dependencies = ["awful", "spiffy", "intarweb"]
 license = "bsd"
-sha256 = "0jmrccwhq14j0ga8ac7vn2rkm3yyskaw3chhzvr8y3j4vsb0kala"
+sha256 = "12xk0jzncbb52sfylnb7apz61fhm581xlc6cb7mci6x6pgj60s9j"
 synopsis = "Server-Sent Events module for Awful"
-version = "0.3"
+version = "0.4"
 
 [awful-ssl]
 dependencies = ["awful", "openssl"]
@@ -317,9 +331,9 @@ version = "5.1"
 [blob-utils]
 dependencies = ["string-utils", "check-errors"]
 license = "bsd"
-sha256 = "1xg81r66yj1i2kd1w6n6w7h462s4xcwdkid5xqjk9gkvy0m0szz2"
+sha256 = "1m5v4h784xvrfs6fmp399fkk2k94rfqwrrgs9p9w71x4643si1b4"
 synopsis = "Blob Utilities"
-version = "2.0.5"
+version = "2.0.6"
 
 [bloom-filter]
 dependencies = ["iset", "message-digest-primitive", "message-digest-type", "message-digest-utils", "check-errors", "record-variants"]
@@ -475,6 +489,13 @@ sha256 = "0xxq4383gircmnaqyjwx1ckr07x5m51h1rx6dbxvsb79pn53cpv9"
 synopsis = "A utility belt for managing your CHICKEN coop"
 version = "0.1.0"
 
+[chicken-blob]
+dependencies = []
+license = "bsd"
+sha256 = "04jsbvlj1qfarhsswy04jyjckbpwwk760nqr3x0pd5lzy3prhcw3"
+synopsis = "a shim egg for chicken-blob"
+version = "1.0.0"
+
 [chicken-doc-admin]
 dependencies = ["matchable", "chicken-doc", "html-parser", "sxml-transforms", "svnwiki-sxml", "srfi-1", "srfi-13", "srfi-69", "regex"]
 license = "bsd"
@@ -562,9 +583,9 @@ version = "1.0.4"
 [color]
 dependencies = ["fmt", "records", "srfi-13"]
 license = "bsd"
-sha256 = "1pxc66arxkzyfqfyv7myzfvqwqakh643cjb3n8pqxgmvmrmfwgfr"
+sha256 = "061lsziapdnn72gh7jy5y1030gmks8kdar434v94cpgk3bdra7mq"
 synopsis = "The SLIB color library"
-version = "1.1"
+version = "1.2"
 
 [colorize]
 dependencies = ["srfi-13", "srfi-1"]
@@ -590,16 +611,16 @@ version = "1.23"
 [commands]
 dependencies = []
 license = "bsd"
-sha256 = "1gxhsw7bwakwds18yd2j3653fdh63xwpi25jnzwshvmzw57himsq"
+sha256 = "0qd7nkgrf25g5x91j08b0hhhd5l5yx0rbihzf36r4g9pyhhkcgjj"
 synopsis = "Helpers for programs that dispatch commands"
-version = "1.0.1"
+version = "1.0.2"
 
 [comparse]
 dependencies = ["lazy-seq", "trie", "matchable", "srfi-1", "srfi-13", "srfi-14", "srfi-69"]
 license = "bsd"
-sha256 = "1marysqqvriycky83s6zh1nwiryrdwwi69l1jl0n090lg817mnzn"
+sha256 = "1fch7pnvyprj515gx3rw6mlhy7hr6hi0ivc3qf8wvm2n51qjf51r"
 synopsis = "Schemely parser combinators"
-version = "3"
+version = "5"
 
 [compile-file]
 dependencies = []
@@ -903,11 +924,11 @@ synopsis = "Error Utilities"
 version = "2.1.2"
 
 [ersatz]
-dependencies = ["datatype", "silex", "lalr", "utf8", "uri-generic", "srfi-1"]
+dependencies = ["datatype", "silex", "lalr", "utf8", "uri-generic", "srfi-1", "vector-lib"]
 license = "lgpl-3"
-sha256 = "0lrrqvgz4zpv1qkc45g0dnjmvkhyxh338wn009cmhj1ingv57yg0"
+sha256 = "1sazrnp11q3hm8d85jjy9iqrc38dq9api4xj68b91xw7blnnwbr2"
 synopsis = "A template engine inspired by Jinja2 and Jingoo."
-version = "1.28"
+version = "1.30"
 
 [espeak]
 dependencies = ["utf8", "foreigners", "srfi-18"]
@@ -975,9 +996,9 @@ version = "0.7"
 [fcp]
 dependencies = ["srfi-1", "srfi-18", "srfi-69", "base64", "regex", "matchable"]
 license = "bsd"
-sha256 = "0sgnz1q1c6qwa8kxw95b27dq1g23cyjc1rcm7fscbyywyf00abxp"
+sha256 = "02wfady3b3jfn4y8s7z073jbblj7afdbjmzfjhcxs18qi8z8v0m8"
 synopsis = "Very basic interface to freenet FCP"
-version = "v0.9"
+version = "v1.2"
 
 [feature-test]
 dependencies = []
@@ -1304,9 +1325,9 @@ version = "0.4"
 [henrietta-cache-git]
 dependencies = ["srfi-1"]
 license = "bsd"
-sha256 = "0mmx7b0xi0b95gz0z2j93r6fmm04y3m22x4n0n1klq8vm71vg5rx"
+sha256 = "1f40bbsqjgaxsv3dpybvqwgplvy4aji86w8ddv6gk95v6vqhiwy1"
 synopsis = "A tool to convert and keep henrietta's cache in a git repository"
-version = "0.0.1"
+version = "0.0.2"
 
 [henrietta-cache]
 dependencies = ["http-client", "matchable", "srfi-1"]
@@ -1357,12 +1378,19 @@ sha256 = "16f1ch4sdb1lfwfq5fa142sjzgvd2l4c6b5q750cfkfz8p6zi1vw"
 synopsis = "High-level HTTP client library"
 version = "1.2.2"
 
+[http-curl]
+dependencies = ["intarweb", "uri-common", "srfi-1", "srfi-13", "srfi-18"]
+license = "bsd-3-clause"
+sha256 = "1b9r0j6bclpjkx29a7svlhqwjxl7gz9hd89aq03k39iy8nb15psv"
+synopsis = "HTTP client based on libcurl with robust HTTPS support"
+version = "0.1.3"
+
 [http-session]
 dependencies = ["intarweb", "simple-sha1", "spiffy", "srfi-1", "srfi-18", "srfi-69", "uri-common"]
 license = "bsd"
-sha256 = "18i7wkm68484kfwhkji2bs7clarz134ai8vi4bvdqppjqzvr5fwg"
+sha256 = "07w86v4nr7yifcd3wf1hdsdl0gqryqhdkd5l2hvfy8f786ys7vk4"
 synopsis = "Facilities for managing HTTP sessions"
-version = "2.11"
+version = "2.12"
 
 [hyde]
 dependencies = ["sxml-transforms", "doctype", "matchable", "scss", "spiffy", "colorize", "intarweb", "uri-common", "svnwiki-sxml", "defstruct", "sxpath", "html-parser", "atom", "rfc3339", "srfi-1", "srfi-13", "srfi-18", "srfi-69"]
@@ -1416,9 +1444,9 @@ version = "1.2"
 [inotify]
 dependencies = ["miscmacros", "queues", "srfi-18", "srfi-69"]
 license = "mit"
-sha256 = "0sr17i3sq85y90y005v6wrfnmchhmrmwz8cj74b0zl997ayla0jd"
+sha256 = "15qkln4s9z0cx0j01i4jnvfsj4iy3nvd8zw15mp5957dj2vq6jmm"
 synopsis = "Bindings to inotify"
-version = "1.1"
+version = "2.0"
 
 [input-parse]
 dependencies = ["srfi-13"]
@@ -1437,9 +1465,9 @@ version = "2.1.0"
 [integer-map]
 dependencies = ["srfi-1", "srfi-128", "srfi-143", "srfi-158"]
 license = "mit"
-sha256 = "093d3dz892g3jw77fzdk5ayjz7qjs7mzd2knil7ci9zs5i8flxyi"
+sha256 = "1vwr2ay1y0gvkyxarjbcsx0d1bywh55zg53dd03i93gb3s694pjz"
 synopsis = "SRFI 224 integer mappings"
-version = "1.0.3"
+version = "1.1.0"
 
 [interfaces]
 dependencies = ["srfi-1"]
@@ -1472,9 +1500,9 @@ version = "0.4"
 [ipfs]
 dependencies = ["http-client", "intarweb", "medea", "srfi-1", "srfi-13", "srfi-189", "srfi-197", "uri-common"]
 license = "unlicense"
-sha256 = "0fyb1nja398fb7gisfy3j7nrhky424kjipakyhi0fy5yrhpgkfrb"
+sha256 = "0kdixqrafhb4q0al41nhdpcnfz8n8wp2pwk7a3mfiv05qd6s0rvl"
 synopsis = "IPFS HTTP API for Scheme"
-version = "0.0.24"
+version = "0.0.26"
 
 [irc]
 dependencies = ["matchable", "regex", "srfi-1"]
@@ -1526,11 +1554,11 @@ synopsis = "Parser combinators for JavaScript Object Notation (JSON)."
 version = "7.0"
 
 [json-rpc]
-dependencies = ["r7rs", "srfi-1", "srfi-18", "srfi-69", "srfi-180"]
+dependencies = ["r7rs", "srfi-1", "srfi-13", "srfi-18", "srfi-69", "srfi-180", "utf8"]
 license = "mit"
-sha256 = "0sw8i11ynbsn80l94nflqb2j4bp87lq608v4r73i5dx6d72jk7aw"
+sha256 = "0pba73lx5pxz9wwixfggjrggfwvzgizgscf8nlav51rxpsg4py23"
 synopsis = "A JSON RPC library for R7RS scheme."
-version = "0.5.0"
+version = "0.6.3.3"
 
 [json-utils]
 dependencies = ["utf8", "srfi-1", "srfi-69", "vector-lib", "miscmacros", "moremacros"]
@@ -1668,9 +1696,9 @@ version = "1.2"
 [llm]
 dependencies = ["medea", "base64", "uri-common", "http-client", "intarweb", "openssl", "srfi-1", "srfi-13", "logger"]
 license = "bsd-3-clause"
-sha256 = "0czgrk4mbz7drap7y27lign0ivx1jxp8q0cazgcwi2ahv6szlwxm"
+sha256 = "0hwcyaj70z4zx3qjzr87ak8jl31qrfsm9paq4zw2rpc5513cx0zj"
 synopsis = "Provider-agnostic LLM chat API client with tool calling support"
-version = "0.0.9"
+version = "0.0.12"
 
 [llrb-syntax]
 dependencies = []
@@ -1715,11 +1743,11 @@ synopsis = "local declarations inspired by ML"
 version = "1.0.1"
 
 [logger]
-dependencies = ["srfi-1", "medea"]
+dependencies = ["srfi-1", "srfi-180"]
 license = "bsd-3-clause"
-sha256 = "1g35cfmmgfwxawna7xf3p9k4a8ix6gy6z4q1424yd1b3jq0smdv2"
+sha256 = "1r656jq18ciicpbmhhcbi1lscsqjjdsv8ny0x3brbmwbdz41z2fm"
 synopsis = "Simple structured logging with per-module level control"
-version = "0.0.6"
+version = "0.0.7"
 
 [loop]
 dependencies = ["srfi-1"]
@@ -1731,9 +1759,9 @@ version = "1.5"
 [lowdown]
 dependencies = ["char-set-literals", "clojurian", "comparse", "fancypants", "srfi-1", "srfi-13", "srfi-14", "srfi-69", "sxml-transforms"]
 license = "bsd"
-sha256 = "0ihnsnjr2mfac2z053ra5167791c3jzz11wvj1fz2jz688pdr6rg"
+sha256 = "1lw6imd5bz4ilfimyxw24j3qwc00k8ffsd0adssp18wdqvzifhgq"
 synopsis = "A pure Chicken Markdown parser"
-version = "3"
+version = "4"
 
 [lru-cache]
 dependencies = ["srfi-69", "matchable"]
@@ -1743,11 +1771,11 @@ synopsis = "Least recently used (LRU) cache"
 version = "0.1.0"
 
 [lsp-server]
-dependencies = ["apropos", "chicken-doc", "json-rpc", "nrepl", "r7rs", "srfi-1", "srfi-18", "srfi-69", "srfi-133", "srfi-180", "uri-generic", "utf8"]
+dependencies = ["apropos", "chicken-doc", "json-rpc", "srfi-1", "srfi-18", "srfi-69", "srfi-133", "srfi-180", "uri-generic", "utf8"]
 license = "mit"
-sha256 = "08lgfg2qdk7nyqw8cgcfn5is7gq1g3vlji27m4llm6k4diknikx5"
+sha256 = "036wr1p7vv8w2zc3nxi1qj9cwadpifs408yil2lhks5v4bvks1a5"
 synopsis = "LSP Server for CHICKEN."
-version = "0.4.8"
+version = "0.4.10"
 
 [macaw]
 dependencies = []
@@ -1819,6 +1847,13 @@ sha256 = "1c7c61wivhn8qrj5rfivr2f0ffjgl4ccd6chk9p705rynjiv7pw0"
 synopsis = "Hygienic MATCH replacement"
 version = "1.2"
 
+[matchertext]
+dependencies = []
+license = "gplv3"
+sha256 = "1w8n896pr4jmrdl2rxk87cmlnr8smhffm071k8wp3ng766xi7msz"
+synopsis = "Reader extension for embedding matchertext as string literals."
+version = "2.0"
+
 [math-utils]
 dependencies = ["memoize", "miscmacros", "srfi-1", "vector-lib"]
 license = "public-domain"
@@ -2004,9 +2039,9 @@ version = "4.0.1"
 [moremacros]
 dependencies = ["srfi-69", "miscmacros", "check-errors"]
 license = "bsd"
-sha256 = "0xwrsak9r77gyq85jhqj1hwjpmv897d8mgzqhw1q7br2clry44sk"
+sha256 = "0m0bl461h15jj86x2zpc8b15fmc9amnwr64n0p8y6lynh7yzsygj"
 synopsis = "More miscellaneous macros"
-version = "2.5.3"
+version = "2.5.4"
 
 [mosquitto]
 dependencies = ["srfi-1"]
@@ -2032,9 +2067,9 @@ version = "2.5"
 [msgpack]
 dependencies = ["matchable", "srfi-1", "srfi-69"]
 license = "bsd"
-sha256 = "1plmvyy274c1qg2d3x44wpddjkj4hz6lglkkg1km4jn4h7f81gwq"
+sha256 = "0nizgv12r96r6xj9bpc6rkkia9qwfkxywl6cj8izg30l62159xgj"
 synopsis = "MessagePack implementation for CHICKEN"
-version = "1.0.3"
+version = "1.0.4"
 
 [multipart-form-data]
 dependencies = ["intarweb", "comparse", "records"]
@@ -2044,11 +2079,11 @@ synopsis = "Reads & decodes HTTP multipart/form-data requests."
 version = "0.2"
 
 [nanograd]
-dependencies = ["test", "srfi-1", "srfi-4", "srfi-42", "srfi-69", "mathh", "vector-lib", "blas", "yasos", "s11n"]
+dependencies = ["test", "srfi-1", "srfi-4", "srfi-42", "srfi-69", "mathh", "vector-lib", "yasos", "s11n", "array-morphisms"]
 license = "lgpl-3"
-sha256 = "0dyxfi1qmjzkf3fx0xqx0d4cd8f7pyzfwvmgmg788xbacmcg53jd"
+sha256 = "0fnz36sxpk2lwzr56b22xfah6y0jlzj5v5l451mp9c1aj5mbg547"
 synopsis = "Minimalistic automatic differentiation framework."
-version = "2.3"
+version = "3.0"
 
 [nanomsg]
 dependencies = ["foreigners", "srfi-18"]
@@ -2169,6 +2204,27 @@ sha256 = "0sw7sxx530bpgl8spxq0k9ry044k8nsn85y4xip0vhwcprjkqhmk"
 synopsis = "Command line option handling"
 version = "0.1.0"
 
+[orm-db-rqlite]
+dependencies = ["orm", "ssql", "http-client", "uri-common", "intarweb", "medea", "logger"]
+license = "bsd-3-clause"
+sha256 = "0q0fkf2ghjv0akgrj4wa6za7b1d80hjy7pdd15k4xy5idhvfmwh4"
+synopsis = "rqlite backend for the orm-db abstract database interface"
+version = "0.0.10"
+
+[orm-db-sqlite]
+dependencies = ["orm", "sqlite3", "ssql", "logger"]
+license = "bsd-3-clause"
+sha256 = "1bqmms46l81fhs67xya5qhgh53i8ywm0bfv36n46jbx6ybblmg02"
+synopsis = "SQLite3 backend for the orm-db abstract database interface"
+version = "0.0.10"
+
+[orm]
+dependencies = ["srfi-1", "srfi-13", "srfi-133", "logger", "sql-null"]
+license = "bsd-3-clause"
+sha256 = "1aiww7b3yh26jbzv0yivwb5a11ccvr1b4p2d5a2wm38z0rp6gi9a"
+synopsis = "Simple ORM with define-model macro and pluggable backends for CHICKEN Scheme"
+version = "0.0.12"
+
 [packrat]
 dependencies = ["srfi-1"]
 license = "mit"
@@ -2225,6 +2281,13 @@ sha256 = "1klqq78pcdg2r8simcyjkdjb9664h5cz2indksjdlpj3ma3zb3ax"
 synopsis = "A library for PDF generation."
 version = "1.1"
 
+[pebble]
+dependencies = ["lowdown", "sxml-transforms", "getopt-long", "srfi-18", "srfi-1", "r7rs"]
+license = "agpl-3.0-only"
+sha256 = "1b5ql698fs73hcjgwjkkq1yzrlarn0zqakm67sq6fs55l93s85lx"
+synopsis = "Simple static site generator"
+version = "0.1.5"
+
 [phosphate]
 dependencies = ["r7rs", "utf8", "srfi-225"]
 license = "bsd-0-clause"
@@ -2459,9 +2522,9 @@ version = "0.1.1"
 [r7rs]
 dependencies = ["matchable", "srfi-1", "srfi-13"]
 license = "bsd"
-sha256 = "08bwp24x20x6cgl9nprw5grhxg022kj2hvmlai1908xaza6fpcn7"
+sha256 = "05ij6wdjjc6qngcxckki8h8gr0x1j2idxbw4kxqdj4fnga7ybmm3"
 synopsis = "R7RS compatibility"
-version = "1.0.12"
+version = "1.0.13"
 
 [rabbit]
 dependencies = ["srfi-1"]
@@ -2477,6 +2540,13 @@ sha256 = "0swkhz2ifg2f5cwpi4njfgjfzvdhr0crkz4w77bnsk4fip86vk6h"
 synopsis = "MT19937 random number generator with Marsaglia and Tang's Ziggurat algorithm to generate random numbers from a non-uniform distribution."
 version = "5.1"
 
+[raw]
+dependencies = []
+license = "gpl-3"
+sha256 = "0qg5m95ja1gc595x85h19dj9bna790sy7q0dpwra385vpbh2qdhx"
+synopsis = "Extended string quasi-literals, similar to SRFI-109."
+version = "1.0"
+
 [raylib]
 dependencies = ["foreigners"]
 license = "mit"
@@ -2697,9 +2767,9 @@ version = "0.1.3"
 [schematra]
 dependencies = ["spiffy", "base64", "simple-sha1", "nrepl", "srfi-1", "srfi-13", "srfi-18", "srfi-69", "chiccup", "medea", "multipart-form-data", "logger"]
 license = "bsd"
-sha256 = "1jf9nafaa2zsmg6r55vslyh0glrp05yq0bja3vbhpxlmfrjdm10l"
+sha256 = "1i33nz44nwxhm0c906d4dwd7n4xnih0xdmjxfdm9ahqvn5g2wj7p"
 synopsis = "Schematra is a minimalistic web server built on top of spiffy"
-version = "0.7.0"
+version = "0.7.1"
 
 [scheme-indent]
 dependencies = ["srfi-1"]
@@ -2886,9 +2956,9 @@ version = "1.3.1"
 [simple-logger]
 dependencies = []
 license = "bsd"
-sha256 = "05d9fjn6m9m8c4n2blig844vhv9cp1rmyrcxnkzxfxxiw9y4wfhf"
+sha256 = "1d854aasfd5n07hn04ylpr3ycl6a25fin3lqmn87d7f3fhgf1m99"
 synopsis = "A very simple logger"
-version = "1.0.0"
+version = "1.0.1"
 
 [simple-loops]
 dependencies = []
@@ -2970,9 +3040,9 @@ version = "1.0.0"
 [slib-wt-tree]
 dependencies = ["typed-records"]
 license = "gplv2"
-sha256 = "0np2nc8z5ddvf3248zq91f6qmv71x8vink8rswlvjb5vidvcf3kp"
+sha256 = "1cc89yd4g5gampqkjm301dnhszf85zmydq349pzqidvf4cw88dsh"
 synopsis = "Weight-balanced trees"
-version = "0.1.6"
+version = "0.2.0"
 
 [slice]
 dependencies = ["srfi-1", "utf8"]
@@ -3138,9 +3208,9 @@ version = "0.0.4"
 [srfi-105]
 dependencies = ["srfi-13", "srfi-1", "srfi-123"]
 license = "mit"
-sha256 = "0wf57aiam3ym5qjhsz4sckdqsfp8lfqasb8jbgjblx77xzb3b3ad"
+sha256 = "185zdr5pq4dn1a9my3zy02j7l6q6ky27vmqhsk9imx5ilhmv2f7k"
 synopsis = "SRFI-105 - curly infix expressions"
-version = "0.1.7"
+version = "0.1.8"
 
 [srfi-111]
 dependencies = ["box"]
@@ -3250,9 +3320,9 @@ version = "1.0.2"
 [srfi-137]
 dependencies = []
 license = "mit"
-sha256 = "10cdlzpr1yid8549d0zfzkmrw9k7qwgy0k5rs744vy65bfmq0k4g"
+sha256 = "0g3zj48xwcavlzb1dp259hwcbd3wlhh0mnfixa4hs6jy66znlkss"
 synopsis = "SRFI-137: Minimal Unique Types"
-version = "0.2"
+version = "0.3"
 
 [srfi-14]
 dependencies = []
@@ -3299,9 +3369,9 @@ version = "0.1"
 [srfi-151]
 dependencies = []
 license = "mit"
-sha256 = "0hscg2342wl2bzbnwl5d0ij1vr7nxn0ly9aqp3n5yh6j9x3hd29i"
+sha256 = "1q9cjaz67y1vnhdiih6kk52kcysxjairwax85w7n2ikz0vr7v56m"
 synopsis = "SRFI 151: Bitwise Operations"
-version = "1.0.2"
+version = "1.0.3"
 
 [srfi-152]
 dependencies = ["utf8"]
@@ -3324,6 +3394,13 @@ sha256 = "0ykdv7pg68dakkpgjirlivgy2qkpl03gg2lnl44dbjl5h0bb94lz"
 synopsis = "SRFI 160: Homogeneous numeric vector libraries"
 version = "0.5.4"
 
+[srfi-170]
+dependencies = ["srfi-1", "srfi-13", "srfi-19", "srfi-121", "chalk"]
+license = "mit"
+sha256 = "007y9smabg9an6sspclz0dlv8zgjirdpqw4d61a8gjwv1nl83x9n"
+synopsis = "SRFI 170: POSIX API"
+version = "0.18"
+
 [srfi-171]
 dependencies = ["r6rs-bytevectors", "vector-lib", "srfi-1", "srfi-69"]
 license = "mit"
@@ -3355,9 +3432,9 @@ version = "1.0.2"
 [srfi-179]
 dependencies = ["srfi-1", "srfi-133", "srfi-160"]
 license = "mit"
-sha256 = "1lyl21nw9z44k90z8yfy21rqpc9sbs7kdlhpjik2bnmzsspcgd90"
+sha256 = "1i9wh4ajlmfi32hk03ymwqvcckvdfl9a0b86n9lrfg61wx3in8ls"
 synopsis = "SRFI-179: Nonempty Intervals and Generalized Arrays (Updated)"
-version = "0.3.0"
+version = "0.3.1"
 
 [srfi-18]
 dependencies = []
@@ -3369,9 +3446,9 @@ version = "0.1.7"
 [srfi-180]
 dependencies = ["srfi-34", "srfi-35", "srfi-158"]
 license = "bsd"
-sha256 = "0qx9fj8cijcm6lsch6wqq5l90rw28k8wc97sc2rz50c2z272hnpr"
+sha256 = "03m1lmdhqqk9sgxf1nfahf8drms45v28xfp4r6x3wixxhybb51cw"
 synopsis = "A JSON parser and printer that supports JSON bigger than memory."
-version = "1.6.2"
+version = "1.6.3"
 
 [srfi-189]
 dependencies = ["srfi-1", "typed-records"]
@@ -3432,16 +3509,16 @@ version = "0.1"
 [srfi-207]
 dependencies = ["srfi-1", "srfi-13", "srfi-151", "r7rs"]
 license = "mit"
-sha256 = "124gl45p6i3mnjlq8hys9m0smc9qnizv0r9lch1sf3qi8pj3v648"
+sha256 = "0rnlafyrqpzkaa4lqmc62asqx6pwyc9hcnyl52rq3psdwcayjlc7"
 synopsis = "SRFI-207: String-notated bytevectors"
-version = "2.0.0"
+version = "2.0.1"
 
 [srfi-209]
 dependencies = ["srfi-1", "srfi-69", "srfi-113", "srfi-128", "srfi-178", "typed-records"]
 license = "mit"
-sha256 = "04fghjk0rfcz0fp71dvwvlxmxshrbmrs85g4l5cx8sp74y047qlv"
+sha256 = "1cgy34sflnmyxjmhz0zwg1ab186hki3fmkzrxc1mp7jjhfz7ynpb"
 synopsis = "SRFI 209: Enums and enum sets"
-version = "1.3.1"
+version = "1.4.2"
 
 [srfi-214]
 dependencies = ["r7rs", "srfi-1", "srfi-145"]
@@ -3509,9 +3586,9 @@ version = "1.0.0"
 [srfi-253]
 dependencies = ["r7rs"]
 license = "mit"
-sha256 = "0lqf45ymbl53c6ysvd2v4kslxxql6i94z18n290nhyvib7g7hgyy"
+sha256 = "0h3bfhxpgbhcl969gw35si24asyi0139cywk2p2pm193d389sklz"
 synopsis = "SRFI 253: Data (Type-)Checking"
-version = "0.2.0"
+version = "0.3.1"
 
 [srfi-259]
 dependencies = ["r7rs"]
@@ -3523,9 +3600,9 @@ version = "2.0.0"
 [srfi-27]
 dependencies = ["srfi-1", "vector-lib", "timed-resource", "miscmacros", "check-errors"]
 license = "bsd"
-sha256 = "0ilrj25qv52y7bwgaswhnz6smpfd3gdrkq5i0zpqy0wjxb5ziqbr"
+sha256 = "0adfisaf2hma4w2lsbl5gv2p4brzz1qx3560q5x5x36msyzh3vcw"
 synopsis = "Sources of Random Bits"
-version = "4.3.1"
+version = "4.3.2"
 
 [srfi-29]
 dependencies = ["srfi-1", "srfi-69", "utf8", "locale", "posix-utils", "condition-utils", "check-errors"]
@@ -3558,9 +3635,9 @@ version = "1.4"
 [srfi-38]
 dependencies = []
 license = "public-domain"
-sha256 = "0pbys0xrzjdsvlwzpvm4sgca9ynxzw6ncmp8gbdxhmwbm1qf71l2"
-synopsis = "A Chicken version of the SRFI-38 reference implementation"
-version = "0.9"
+sha256 = "0bzwkkb54kbfnfgiys2f53mcjsgiwrclmnyi05kvkhy0526xfbgp"
+synopsis = "SRFI 38: External representation for data with shared structure"
+version = "0.10"
 
 [srfi-4-comprehensions]
 dependencies = ["srfi-42"]
@@ -3600,9 +3677,9 @@ version = "2.0"
 [srfi-48]
 dependencies = ["srfi-38"]
 license = "mit"
-sha256 = "153ipqaz7740vr50sq639vk5vs8wxd8lmfpa0vk17qzw5skmnhp6"
+sha256 = "1bzi8qj9jykzx0i7grgq734vgfkxll5271vvd28ggldcj7pybh6d"
 synopsis = "SRFI-48: Intermediate Format Strings"
-version = "1.0.0"
+version = "1.1.0"
 
 [srfi-5]
 dependencies = []
@@ -3635,9 +3712,9 @@ version = "0.5"
 [srfi-64]
 dependencies = []
 license = "srfi"
-sha256 = "0ga9qksagm3fcvg3427w7zhl7g9lbxfb6sb98vl8b0swwz8wz8hr"
-synopsis = "SRFI 64:\"A Scheme API for test suites\" implementation"
-version = "1.0.5"
+sha256 = "1a1zj7ifgcccgfc4rkrv9a8l53nhx1cwyz6p7cypkkis0pniyxfw"
+synopsis = "SRFI 64: A Scheme API for test suites"
+version = "1.0.7"
 
 [srfi-66]
 dependencies = []
@@ -3684,9 +3761,9 @@ version = "0.1"
 [srfi-78]
 dependencies = ["srfi-42"]
 license = "mit"
-sha256 = "0x50wcb0nsi5p355y0kma23y8wbikk3as2wlspwgfmp25g9ld0il"
+sha256 = "0m916n23n5kvfa19p5j52dh32h0qmwrarkp7yh1r6a13ic7d53za"
 synopsis = "SRFI-78: Lightweight testing"
-version = "0.5"
+version = "0.5.2"
 
 [srfi-90]
 dependencies = ["srfi-69-weak"]
@@ -3810,9 +3887,9 @@ version = "1.39"
 [stty]
 dependencies = ["foreigners", "srfi-69"]
 license = "bsd"
-sha256 = "0pdry1874iswsm1bq1q38xv2ijf6hq9pwxisapgifjw0wgcld3i0"
+sha256 = "1f7niwywlja5md80qgxcr7g1flzzqg0gwmh8vpkzw6mg1syd3iwx"
 synopsis = "stty-style interface to termios"
-version = "0.7"
+version = "1.0"
 
 [sundials]
 dependencies = ["srfi-1", "srfi-69", "srfi-13", "compile-file"]
@@ -3831,9 +3908,9 @@ version = "1.15"
 [svn-client]
 dependencies = []
 license = "public-domain"
-sha256 = "0xxnk0pnvv6n8zf7wz720nzj03yx15xdiczpkwvhr87rafy02smy"
+sha256 = "055d5abq4y4lhrlclpzgbnj88wxq4si5rbcwkam9hkklxg7w6hn2"
 synopsis = "A wrapper around Subversion's libsvn_client C library."
-version = "1.2"
+version = "1.2.1"
 
 [svnwiki-sxml]
 dependencies = ["matchable", "html-parser", "sxml-transforms", "srfi-13", "srfi-1", "regex"]
@@ -3845,9 +3922,9 @@ version = "0.2.14"
 [svnwiki2html]
 dependencies = ["qwiki", "svnwiki-sxml", "sxml-transforms"]
 license = "bsd"
-sha256 = "132g33b7340wjb6r190jq42y3vxrhr5qkpl8xsg8f8zzmdymjz2i"
+sha256 = "19scp97qhdmgx8l0r3y7avswl96ifjqarlmsq0v0fq13jw8s95w6"
 synopsis = "A program to convert svnwiki syntax to HTML"
-version = "0.1.1"
+version = "0.1.3"
 
 [sxml-modifications]
 dependencies = ["srfi-1", "sxpath"]
@@ -3989,6 +4066,13 @@ sha256 = "1ywncpcvd9hxix5vqap9hidwxy4cw2xhmi9qdn70y47q2hmh2zjm"
 synopsis = "Thread Utilities"
 version = "2.2.10"
 
+[tick]
+dependencies = ["commands", "optimism", "simple-logger", "simple-sha1", "srfi-1", "srfi-13", "xdg-basedir"]
+license = "bsd"
+sha256 = "1plzm5f96i6x9mh92fcd3scq8gh4rdxydz1sml72mnfh41bmz2iy"
+synopsis = ""
+version = "0.0.1"
+
 [tiger-hash]
 dependencies = ["message-digest-primitive"]
 license = "bsd"
@@ -4258,16 +4342,16 @@ version = "1.0.0"
 [x11-colors]
 dependencies = ["srfi-1", "srfi-13", "matchable"]
 license = "bsd"
-sha256 = "1fj8swh4s4gwif2dp59ls0vbdi2d5w50b2q2q00yiyvlr7smm4hs"
+sha256 = "0aavya4f67c5gzb9p7rn4389kkf31fxmfhl4kzgqyfmayyawm6w4"
 synopsis = "named standard colors as available in X11"
-version = "1.1"
+version = "1.2.1"
 
 [xdg-basedir]
 dependencies = []
 license = "bsd"
-sha256 = "0ck91mxsyyrsdmxx3gi6p0dg1i9y5z9g77kvh6y0x20d0s3ymv0w"
+sha256 = "0f014qwwbj4gwxybcy491vznlwyhvx6wb5gzmjjpjkqgk2il24fb"
 synopsis = "Implementation of the XDG Base Directory Specification"
-version = "1.0.0"
+version = "1.0.1"
 
 [xj]
 dependencies = ["fmt", "html-parser", "srfi-1", "utf8", "brev-separate"]
diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
index 68adb76e0ee2..0e066f8fc997 100644
--- a/pkgs/development/compilers/chicken/5/overrides.nix
+++ b/pkgs/development/compilers/chicken/5/overrides.nix
@@ -26,6 +26,15 @@ let
   addToCscOptions = opt: old: {
     env.CSC_OPTIONS = lib.concatStringsSep " " ([ old.env.CSC_OPTIONS or "" ] ++ lib.toList opt);
   };
+  # chicken-install installs every .egg it finds, so keep only the canonical <eggName>.egg.
+  removeBundledEggs = eggName: old: {
+    preBuild = (old.preBuild or "") + ''
+      for f in *.egg; do
+        [ -e "$f" ] || continue
+        [ "$f" = "${eggName}.egg" ] || rm "$f"
+      done
+    '';
+  };
 in
 {
   breadline = addToBuildInputs pkgs.readline;
@@ -56,6 +65,7 @@ in
       ];
     };
   espeak = addToBuildInputsWithPkgConfig pkgs.espeak-ng;
+  http-curl = addToBuildInputsWithPkgConfig pkgs.curl;
   ephem = addToBuildInputs pkgs.libnova;
   exif = addToBuildInputsWithPkgConfig pkgs.libexif;
   expat =
@@ -114,17 +124,14 @@ in
   hypergiant = addPkgConfig;
   icu = addToBuildInputsWithPkgConfig pkgs.icu;
   imlib2 = addToBuildInputsWithPkgConfig pkgs.imlib2;
-  inotify =
-    old:
-    (addToBuildInputs (lib.optional stdenv.hostPlatform.isDarwin pkgs.libinotify-kqueue) old)
-    // lib.optionalAttrs stdenv.hostPlatform.isDarwin (addToCscOptions "-L -linotify" old);
+  # "Error: extension is not targeted for this system: \"inotify\""
+  inotify = brokenOnDarwin;
   leveldb = addToBuildInputs pkgs.leveldb;
   libyaml = old: {
     env.NIX_CFLAGS_COMPILE = "-Wno-error=format-security";
   };
   lmdb-ht = addToBuildInputs pkgs.lmdb;
   magic = addToBuildInputs pkgs.file;
-  magic-pipes = addToBuildInputs pkgs.chickenPackages_5.chickenEggs.regex;
   # requires PCRE
   mdh = broken;
   # missing dependency in upstream egg
@@ -142,6 +149,7 @@ in
       '';
       env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
     };
+  nanograd = addToPropagatedBuildInputs (with chickenEggs; [ blas ]);
   nanomsg = addToBuildInputs pkgs.nanomsg;
   ncurses = addToBuildInputsWithPkgConfig [ pkgs.ncurses ];
   oauthtoothy =
@@ -157,6 +165,9 @@ in
     pkgs.ocl-icd
   ];
   openssl = addToBuildInputs pkgs.openssl;
+  orm-db-rqlite = removeBundledEggs "orm-db-rqlite";
+  orm-db-sqlite = removeBundledEggs "orm-db-sqlite";
+  orm = removeBundledEggs "orm";
   plot = addToBuildInputs pkgs.plotutils;
   postgresql = addToBuildInputsWithPkgConfig pkgs.libpq;
   pyffi = addToBuildInputsWithPkgConfig pkgs.python3;
@@ -219,7 +230,7 @@ in
   svn-client =
     old:
     (addToBuildInputs [ pkgs.subversion pkgs.aprutil ] old)
-    // (addToNativeBuildInputs pkgs.apr old)
+    // (addToNativeBuildInputs [ pkgs.apr pkgs.pkg-config ] old)
     // {
       postPatch =
         let
@@ -227,7 +238,9 @@ in
           aprUtilInclude = "${lib.getDev pkgs.aprutil}/include";
         in
         ''
-          substituteInPlace build-svn-client svn-client.setup \
+          substituteInPlace build-svn-client \
+            --replace-fail 'CFLAGS="$CFLAGS `pkg-config --cflags libsvn_client`"' 'CFLAGS="$CFLAGS `pkg-config --cflags libsvn_client` -I${svnInclude}"'
+          substituteInPlace svn-client.setup \
             --replace-fail '-I/usr/include/subversion-1' "-I${svnInclude}" \
             --replace-fail '-I/usr/local/include/subversion-1' "-I${aprUtilInclude} -I${svnInclude}"
         '';
@@ -337,6 +350,17 @@ in
         chickenEggs.foreigners
       ];
     };
+  # cond-expand has no chicken-5 clause any more
+  slib-wt-tree = broken;
+  srfi-137 = broken;
+  srfi-38 = broken;
+  # depends on srfi-38, which is broken
+  magic-pipes = broken;
+  srfi-48 = broken;
+  # imports scheme.base, which CHICKEN 5 does not provide
+  matchertext = broken;
+  # csc: file `lsp-server.private.chicken.import.scm' does not exist
+  lsp-server = broken;
   canvas-draw = broken;
   gemini = broken;
   gemini-client = broken;
diff --git a/pkgs/development/compilers/chicken/6/deps.toml b/pkgs/development/compilers/chicken/6/deps.toml
index 535a9b14049c..b40b8b3c14f5 100644
--- a/pkgs/development/compilers/chicken/6/deps.toml
+++ b/pkgs/development/compilers/chicken/6/deps.toml
@@ -6,6 +6,13 @@ sha256 = "1s5w877mlqk5v47vk7d4xcj76sizlxm34yd91bgm2bwwkifn9z40"
 synopsis = "Create unique abbreviations for a list of strings"
 version = "1.0"
 
+[abnf]
+dependencies = ["srfi-1", "utf8", "lexgen", "matchable", "datatype"]
+license = "gpl-3"
+sha256 = "0k7byb2q1hsq3s2m2g0nm5rp5i6bz2br0l0rdrlar1pi30xnvzkm"
+synopsis = "Parser combinators for Augmented BNF grammars (RFC 4234)."
+version = "9.1"
+
 [address-info]
 dependencies = ["srfi-1"]
 license = "bsd"
@@ -34,6 +41,20 @@ sha256 = "05x659abn65mrplvk7lyvy44s4p2w8kwrz1bv2isi1qsnmfnnfgy"
 synopsis = "CHICKEN apropos"
 version = "4.0.2"
 
+[array-morphisms-blas]
+dependencies = ["srfi-4", "blas", "array-morphisms"]
+license = "lgpl-3"
+sha256 = "0vcf0x7xc89r9zfjg2lvpq1801adrkb3a3fm4k2gp30w4szzx03n"
+synopsis = "System-BLAS-based backend for array-morphisms."
+version = "1.0"
+
+[array-morphisms]
+dependencies = ["srfi-1", "srfi-4", "srfi-69", "datatype", "matchable", "random-mtzig"]
+license = "lgpl-3"
+sha256 = "0h81mkzcvpd9ifidmin6imdcipvczc73q7q5jvlh8c4zjncks6md"
+synopsis = "Structure-preserving transformations between arrays."
+version = "1.2"
+
 [autocompile]
 dependencies = ["matchable"]
 license = "public-domain"
@@ -146,6 +167,13 @@ sha256 = "0xrag4m7354smzlg5dgwk1znvqcxhi15b9qsr7xmbx04v8jrmzdp"
 synopsis = "cffi bindings to iconv glibc. On bytevectors"
 version = "1.0.2"
 
+[byte-sequence]
+dependencies = ["srfi-1"]
+license = "lgpl-3"
+sha256 = "1vq4zmina4f5gzxf9m9d6590zhhc036skwq58p78sp05mw6ng0da"
+synopsis = "Byte array utility procedures for byte sequences."
+version = "3.0"
+
 [bytevector-utils]
 dependencies = ["string-utils", "check-errors"]
 license = "bsd"
@@ -153,6 +181,13 @@ sha256 = "1z9ybzbr6vp7w79ric5f8jfdy28s9pvm87h9pfgy2mq3jcsqpm0k"
 synopsis = "Bytevector Utilities"
 version = "1.0.1"
 
+[cairo]
+dependencies = ["srfi-1", "srfi-13"]
+license = "lgpl-2.1"
+sha256 = "10pqmjrxw7ijcmz8r5ayb7y4bc856lr9k7a5lhqxn8k5fh6z184b"
+synopsis = "Chicken bindings for Cairo, a vector graphics library"
+version = "1.3"
+
 [chalk]
 dependencies = ["srfi-1", "srfi-13", "getopt-long"]
 license = "bsd"
@@ -279,6 +314,13 @@ sha256 = "0pjrf705ri2cxqnvc3648ww71zgn163r4g7a3wf5zwnhsha2fmya"
 synopsis = "Greedy solver for the coin change problem"
 version = "1.0.4"
 
+[color]
+dependencies = ["fmt", "records", "srfi-13"]
+license = "bsd"
+sha256 = "061lsziapdnn72gh7jy5y1030gmks8kdar434v94cpgk3bdra7mq"
+synopsis = "The SLIB color library"
+version = "1.2"
+
 [colorize]
 dependencies = ["srfi-13", "srfi-1"]
 license = "mit"
@@ -296,9 +338,9 @@ version = "1.0.2"
 [comparse]
 dependencies = ["lazy-seq", "trie", "matchable", "srfi-1", "srfi-13", "srfi-14", "srfi-69"]
 license = "bsd"
-sha256 = "190pwrzvclfvh6l7hhr3if1nxs68s801kfiw655wb9ry1291f4q9"
+sha256 = "1fch7pnvyprj515gx3rw6mlhy7hr6hi0ivc3qf8wvm2n51qjf51r"
 synopsis = "Schemely parser combinators"
-version = "4"
+version = "5"
 
 [compile-file]
 dependencies = []
@@ -324,9 +366,9 @@ version = "0.1"
 [coops-utils]
 dependencies = ["srfi-1", "srfi-13", "check-errors", "coops"]
 license = "bsd"
-sha256 = "0rjmcdx1ymvqc3av3iz27ngi5qgwgimb62blzd471fapichjw3x7"
+sha256 = "16f0cxilhc0rjyamc4ll62w66a252gj665vhdf4yyfaijv88n15y"
 synopsis = "coops utilities"
-version = "3.0.0"
+version = "3.1.0"
 
 [coops]
 dependencies = ["matchable", "miscmacros", "record-variants", "srfi-1"]
@@ -338,16 +380,23 @@ version = "1.6"
 [crunch]
 dependencies = ["srfi-1", "srfi-13", "matchable"]
 license = "bsd"
-sha256 = "1lfvnzxnvkry74jj4lx2bcib9dr82hm7332mjsyk34ncf6162sj2"
+sha256 = "06zh43ak51vfj4qj67f75gidsjsxr1c4j588p1q5hpikyr4lqbby"
 synopsis = "An embedded compiler for a statically typed subset of R7RS Scheme"
-version = "0.998"
+version = "0.9991"
 
 [csm]
 dependencies = ["matchable", "srfi-1", "srfi-13", "srfi-14", "miscmacros"]
 license = "bsd"
-sha256 = "0yqsbvv9yhlymi811vclvaq3z05rwldn0p1zzhz5as3s3lr63xz3"
+sha256 = "0f72gxmpp05w9xg3fbiy54s0bfp7akc1k6c3vbpdda6fmcf276gl"
 synopsis = "a build system"
-version = "0.95"
+version = "0.96"
+
+[csv-abnf]
+dependencies = ["utf8", "abnf", "lexgen"]
+license = "gpl-3"
+sha256 = "121bzq1771fjjsk2d9mkzl3rnpjqgqn49hv09di3h4ysv5hnjcip"
+synopsis = "Parsing and formatting of comma-separated values (CSV)."
+version = "6.2"
 
 [dataframe]
 dependencies = ["srfi-1", "srfi-69", "srfi-127", "utf8", "vector-lib", "yasos", "rb-tree", "fmt", "statistics", "iset"]
@@ -408,9 +457,9 @@ version = "3.2.0"
 [dot-locking]
 dependencies = ["srfi-13", "srfi-18"]
 license = "bsd"
-sha256 = "0zn62v9jinvyynk44gk6f5m2vib606gky1y785875ik9y9zfv21n"
+sha256 = "1kq40vn6hv1yh6k5rj6jwh8b4az99snbrrlfplimdbql17jll86v"
 synopsis = "advisory locking mechanism based on standard file operations"
-version = "0.4"
+version = "0.5"
 
 [dotenv]
 dependencies = ["srfi-13"]
@@ -422,9 +471,9 @@ version = "v1.0.1"
 [dynamic-import]
 dependencies = []
 license = "public-domain"
-sha256 = "19pq925fdhwm042nl583iv4w7z27ab1pwjmdaawai70b5ci0kzpm"
+sha256 = "0hbzzx7k0lxl5cv03zb3pmrj644a761vsvdlhr137ja0khrv8qs7"
 synopsis = "Dynamic Import"
-version = "1.4.2"
+version = "1.6.0"
 
 [edward]
 dependencies = ["srfi-1", "srfi-14", "srfi-37", "matchable", "posix-regex"]
@@ -440,6 +489,13 @@ sha256 = "09fvk82l23jdz50yjd9a70x4d9213rcvc5prdw6zs61vkj9axnsi"
 synopsis = "Creates tarballs for eggs in henrietta cache"
 version = "1.1.0"
 
+[ersatz]
+dependencies = ["datatype", "silex", "lalr", "utf8", "uri-generic", "srfi-1", "vector-lib"]
+license = "lgpl-3"
+sha256 = "15rj89jp47380lnq9zzm1wz3yjar2mhyib7h8d9cmjgqj7s4yy7y"
+synopsis = "A template engine inspired by Jinja2 and Jingoo."
+version = "1.31"
+
 [espeak]
 dependencies = []
 license = "gpl-3.0"
@@ -461,6 +517,13 @@ sha256 = "0fpq5xglclyk5yjfc24jgawa1n5saqpkc67g3rmwsrw4pwjhi314"
 synopsis = "A simple 2D and 3D graphics library for X11"
 version = "3.2"
 
+[fancypants]
+dependencies = ["srfi-1", "srfi-13"]
+license = "bsd"
+sha256 = "1zrc0834r22laj43k0za5i9185bv31ci4i93qw0z05by3ny0aqvm"
+synopsis = "Automatic ASCII smart quotes and ligature handling for SXML"
+version = "0.6"
+
 [fast-generic]
 dependencies = ["srfi-1", "matchable"]
 license = "bsd"
@@ -468,12 +531,19 @@ sha256 = "0vlw3iwdsb5z8jiwc1q39f6n009hzpqbh2q4zbb0jchkdjmrb1c7"
 synopsis = "fast-generic functions"
 version = "0.7"
 
+[fcp]
+dependencies = ["srfi-1", "srfi-18", "srfi-69", "base64", "regex", "matchable"]
+license = "bsd"
+sha256 = "02wfady3b3jfn4y8s7z073jbblj7afdbjmzfjhcxs18qi8z8v0m8"
+synopsis = "Very basic interface to freenet FCP"
+version = "v1.2"
+
 [feathers]
 dependencies = []
 license = "bsd"
-sha256 = "012v7rhxp75y9vnab4yvq9fnr2g6sln50jk1fyrghr3y1gvvix2i"
+sha256 = "1gxr02rm5ll5jx74q5myxkdkiywn3sxr6sd3xjk6h00sn78d8cyd"
 synopsis = "A simple debugger for CHICKEN"
-version = "0.1"
+version = "0.2"
 
 [filepath]
 dependencies = ["matchable", "srfi-1", "srfi-13", "srfi-14"]
@@ -492,9 +562,9 @@ version = "0.8.14"
 [foreigners]
 dependencies = ["matchable"]
 license = "bsd"
-sha256 = "1a555qfn6r6njb6qjaw8v1ma4zzmfr7ssknwvd1ba8bl6xghka85"
+sha256 = "0hn24x6kgnjjnpqdjkhpad5qap7wm3jbww9061628x5395yhpkpc"
 synopsis = "Foreign helper macros"
-version = "1.5.1"
+version = "1.6"
 
 [format]
 dependencies = ["srfi-13"]
@@ -524,6 +594,13 @@ sha256 = "1p1x17nw2vh3dag83hl6g2p9xr0srhb0j3bx5y18lmsf3l0j3jzk"
 synopsis = "Interface based sequence library"
 version = "0.91"
 
+[fusion-arrays]
+dependencies = ["datatype", "matchable", "random-mtzig", "srfi-69"]
+license = "gpl-3"
+sha256 = "0hnl59xabx74g2b78bbs7rwhp7h04cszig3s0al22sp7ln9wjxfw"
+synopsis = "Fusion arrays."
+version = "1.1"
+
 [futures]
 dependencies = ["srfi-18"]
 license = "bsd"
@@ -559,6 +636,20 @@ sha256 = "054xnz9fsdk30plzw9rp944s03g2azrmnwcdji6d5wwx10v773hd"
 synopsis = "Command line option parsing."
 version = "4.0"
 
+[getopt-utils]
+dependencies = ["srfi-1", "getopt-long"]
+license = "bsd"
+sha256 = "0qc8yv0frrqbma2yygs2jyakgxij9r0gf5ail37sh108qbkyi8s5"
+synopsis = "Utilities for getopt-long"
+version = "1.3.0"
+
+[ggplot]
+dependencies = ["srfi-1", "datatype", "matchable", "yasos", "statistics", "pdf"]
+license = "gpl-3"
+sha256 = "1xqcaf7m6g96vlm3iwlz48lrdb7kjvkryl32w2rdcr5ch15nlk03"
+synopsis = "A declarative plotting system based on Grammar of Graphics."
+version = "1.4"
+
 [graph-bfs]
 dependencies = ["srfi-1", "iset", "matchable", "yasos", "digraph"]
 license = "gpl-3"
@@ -646,9 +737,9 @@ version = "2.0.1"
 [http-session]
 dependencies = ["intarweb", "simple-sha1", "spiffy", "srfi-1", "srfi-18", "srfi-69", "uri-common"]
 license = "bsd"
-sha256 = "18i7wkm68484kfwhkji2bs7clarz134ai8vi4bvdqppjqzvr5fwg"
+sha256 = "07w86v4nr7yifcd3wf1hdsdl0gqryqhdkd5l2hvfy8f786ys7vk4"
 synopsis = "Facilities for managing HTTP sessions"
-version = "2.11"
+version = "2.12"
 
 [icu]
 dependencies = ["utf8", "srfi-13", "srfi-1", "foreigners", "chalk"]
@@ -657,6 +748,13 @@ sha256 = "0ql50rymyzqaglv1q396shmlv1fi6qdgkbx0zdsjjj54j7ivw1ca"
 synopsis = "Chicken bindings to the ICU unicode library"
 version = "0.3.4"
 
+[inotify]
+dependencies = ["miscmacros", "queues", "srfi-18", "srfi-69"]
+license = "mit"
+sha256 = "15qkln4s9z0cx0j01i4jnvfsj4iy3nvd8zw15mp5957dj2vq6jmm"
+synopsis = "Bindings to inotify"
+version = "2.0"
+
 [input-parse]
 dependencies = ["srfi-13"]
 license = "public-domain"
@@ -678,6 +776,13 @@ sha256 = "1vwr2ay1y0gvkyxarjbcsx0d1bywh55zg53dd03i93gb3s694pjz"
 synopsis = "SRFI 224 integer mappings"
 version = "1.1.0"
 
+[internet-message]
+dependencies = ["yasos", "utf8", "abnf"]
+license = "gpl-3"
+sha256 = "0jk1i0drsv66sjn378zbmy980cn894dwi7iakjnpmwsjwxvcxkbc"
+synopsis = "Parser combinators for Internet Message Format (RFC 5322)."
+version = "8.0"
+
 [iset]
 dependencies = []
 license = "bsd"
@@ -685,6 +790,20 @@ sha256 = "1v797b31369b625pd27dbqc6r988z9cgiipp187y8kgfa5dm69xn"
 synopsis = "Integer sets"
 version = "2.3.1"
 
+[json-abnf]
+dependencies = ["abnf", "utf8", "srfi-1"]
+license = "gpl-3"
+sha256 = "0kswdiwms1adziyxffz0f13xy738f60p4b093bx42b1mqilqshvv"
+synopsis = "Parser combinators for JavaScript Object Notation (JSON)."
+version = "8.0"
+
+[json-rpc]
+dependencies = ["srfi-1", "srfi-13", "srfi-18", "srfi-48", "srfi-69", "srfi-180"]
+license = "mit"
+sha256 = "18q9vsshiq0rkgpkvlk7r4iqbfdm96mg7rixim9ny3fjsrdxrpbs"
+synopsis = "A JSON RPC library for R7RS scheme."
+version = "0.6.5.2"
+
 [json]
 dependencies = ["packrat", "srfi-1", "srfi-69"]
 license = "mit"
@@ -713,6 +832,13 @@ sha256 = "0x924nms0wmn167vbay49zqbkfc7sxycjn3bkhvm3qv1ds738f8n"
 synopsis = "Lay eggs efficiently"
 version = "0.4.0"
 
+[lazy-ffi]
+dependencies = ["bind", "srfi-1", "srfi-69"]
+license = "bsd"
+sha256 = "0lr29nglakjghgv6xsnd9l45500qdacs3sjmnm5l9kwxdrhg6kzv"
+synopsis = "A foreign function interface for lazy programmers"
+version = "1.8.7"
+
 [lazy-seq]
 dependencies = ["srfi-1"]
 license = "bsd"
@@ -727,6 +853,13 @@ sha256 = "0166c24khjcwih0b848171dj0ka0jxikvp9v2vza77zii9nzfrfa"
 synopsis = "Bindings for image-processing library 'leptonica'"
 version = "0.2.4"
 
+[leveldb]
+dependencies = []
+license = "bsd"
+sha256 = "03h3mnp128hx6pvcnk5f6ywkvkzl1bbidjmjmb32xhr3913af18q"
+synopsis = "Bindings to Google's LevelDB Key-Value Store"
+version = "6.1.2"
+
 [levenshtein]
 dependencies = ["srfi-1", "srfi-13", "srfi-63", "srfi-69", "vector-lib", "miscmacros", "record-variants", "check-errors"]
 license = "bsd"
@@ -762,6 +895,13 @@ sha256 = "1x199lr186ybk628j8m6lfazs45s6nbwpag6b9w334pkmz3xkri9"
 synopsis = "Provides locale operations"
 version = "0.10.1"
 
+[lowdown]
+dependencies = ["char-set-literals", "clojurian", "comparse", "fancypants", "srfi-1", "srfi-13", "srfi-14", "srfi-69", "sxml-transforms"]
+license = "bsd"
+sha256 = "1lw6imd5bz4ilfimyxw24j3qwc00k8ffsd0adssp18wdqvzifhgq"
+synopsis = "A pure Chicken Markdown parser"
+version = "4"
+
 [mailbox]
 dependencies = ["srfi-1", "srfi-18"]
 license = "bsd"
@@ -790,6 +930,13 @@ sha256 = "0h2awlx5y00i5mvqna1wj5ydxg86hc5lvd2fxdl3ypd7gcgz0y92"
 synopsis = "Hygienic MATCH replacement"
 version = "1.2"
 
+[matchertext]
+dependencies = []
+license = "gplv3"
+sha256 = "1w8n896pr4jmrdl2rxk87cmlnr8smhffm071k8wp3ng766xi7msz"
+synopsis = "Reader extension for embedding matchertext as string literals."
+version = "2.0"
+
 [math-utils]
 dependencies = ["srfi-1", "vector-lib", "memoize", "miscmacros", "fx-utils"]
 license = "public-domain"
@@ -818,6 +965,13 @@ sha256 = "1kqanlldwvav2ql0phf9d1iawwmgd4kh12kdsmlqfzgimm0lccxk"
 synopsis = "Computes MD5 (RFC1321) checksums"
 version = "4.2.0"
 
+[memcached]
+dependencies = ["base64", "srfi-13", "srfi-14"]
+license = "bsd"
+sha256 = "1la9alvsbs94h55j480n5gpjf0xrlmndlmlyhs98sgxr07c1p8j3"
+synopsis = "Client interface to the Memcached protocol."
+version = "1.6"
+
 [memoize]
 dependencies = ["srfi-69"]
 license = "bsd"
@@ -842,16 +996,23 @@ version = "4.4.0"
 [message-digest-type]
 dependencies = ["string-utils", "message-digest-primitive", "check-errors"]
 license = "bsd"
-sha256 = "0p0x9ny7c6jks54djwkc0c539227g1i0dpn516py0hprgm8h7z9h"
+sha256 = "1ajpxvq9wxjczlfj0658hrjk41cdjd0g769jxbzqmccqq84kasf2"
 synopsis = "Message Digest Type"
-version = "4.4.1"
+version = "4.4.3"
+
+[message-digest-utility]
+dependencies = ["srfi-1", "srfi-13", "message-digest", "xdg-basedir", "dynamic-import"]
+license = "bsd"
+sha256 = "0h2fgqsp3i7aca9n7nvwwr0bxjfcr332iknrwvy4s0pscg2jgr19"
+synopsis = "A message-digest utility"
+version = "0.1.2"
 
 [message-digest-utils]
 dependencies = ["bytevector-utils", "string-utils", "memory-mapped-files", "message-digest-primitive", "message-digest-type", "check-errors", "miscmacros"]
 license = "bsd"
-sha256 = "0bf6znm2a05aj09bk2jia5hqbfxhpq4cj8mibrsma2v7h97633am"
+sha256 = "075vazsbyc9sr5lxiyn2v5pzb9ssclkrqhyis3ygn66y4wxpxl1k"
 synopsis = "Message Digest Support"
-version = "4.4.1"
+version = "4.4.2"
 
 [message-digest]
 dependencies = ["message-digest-primitive", "message-digest-type", "message-digest-utils"]
@@ -902,6 +1063,13 @@ sha256 = "1jjn56mvxm4y57bzp2a1fp3ajbagxl7jh1ciqsmzbzwikm6iglkl"
 synopsis = "More miscellaneous macros"
 version = "3.1.2"
 
+[mpi]
+dependencies = ["srfi-1", "srfi-13", "srfi-14", "srfi-1", "compile-file"]
+license = "gpl-3"
+sha256 = "1n4hplpcwqjfvk0hgkq2n995k5yhsrxpvqjmgl0gw33g93v5cxn8"
+synopsis = "Message-passing Interface (MPI)"
+version = "2.7"
+
 [msgpack]
 dependencies = ["matchable", "srfi-1", "srfi-69"]
 license = "bsd"
@@ -919,9 +1087,9 @@ version = "3.1"
 [nutils]
 dependencies = ["srfi-1", "srfi-13", "srfi-14"]
 license = "bsd-2"
-sha256 = "11bkjip5yg40s28l9xwi8vgjyqfbs7q32fd6c27lrkc4nxfsp5ip"
+sha256 = "03iwhbv5g0sd66542s4sii23anywfm45m6pwlm6iwnj1fj5bknvp"
 synopsis = "An eclectic set of utilities"
-version = "0.4.5"
+version = "0.4.5.1"
 
 [object-evict]
 dependencies = ["srfi-69"]
@@ -965,6 +1133,20 @@ sha256 = "1rs7irfgq7sfz3ng3m5qhsgh5fhkvwpdfihr65csyzk8pa6k0j31"
 synopsis = "Password-Based Key Derivation Function as defined in RFC2898"
 version = "1.4"
 
+[pdf]
+dependencies = ["srfi-1", "regex", "format"]
+license = "bsd"
+sha256 = "1rr85jfvmw70rcln8hr2nhp4nll08jksg2b5zzp0shggk0y65x4r"
+synopsis = "A library for PDF generation."
+version = "2.1"
+
+[pebble]
+dependencies = ["lowdown", "sxml-transforms", "getopt-long", "srfi-18", "srfi-1", "r7rs"]
+license = "agpl-3.0-only"
+sha256 = "1b5ql698fs73hcjgwjkkq1yzrlarn0zqakm67sq6fs55l93s85lx"
+synopsis = "Simple static site generator"
+version = "0.1.5"
+
 [posix-groups]
 dependencies = []
 license = "bsd"
@@ -972,6 +1154,13 @@ sha256 = "0zixzridmdjj0w2bvn5j6iqb4vlk7x5gpzs2clywc7kvgh172h8y"
 synopsis = "Access POSIX group information"
 version = "0.3"
 
+[posix-mq]
+dependencies = ["srfi-1", "compile-file"]
+license = "bsd"
+sha256 = "0hc51i8vd0cr9bwnsrwm3kl6bc2207j5bcf2hwkihwbc5r0kh748"
+synopsis = "POSIX message queues API"
+version = "1.3"
+
 [posix-regex]
 dependencies = ["r7rs"]
 license = "gpl-3"
@@ -979,12 +1168,19 @@ sha256 = "0ds5i7whn3ivxajc3rhqwnifh1iv4v6gmqakq5aq53x3ngsiz81f"
 synopsis = "A thin wrapper around POSIX regular expression matching"
 version = "0.1.3"
 
+[posix-shm]
+dependencies = ["srfi-1", "compile-file"]
+license = "bsd"
+sha256 = "04klvk91p44lbwdpzm86z5hn92pg7s3vrxg600yjdi9yz9jzx093"
+synopsis = "POSIX shared memory API"
+version = "1.6"
+
 [posix-utils]
 dependencies = ["srfi-1", "srfi-13", "srfi-14", "check-errors"]
 license = "bsd"
-sha256 = "0kmk258581zgzna79a0ld2l65161wvf739njn37x8csmyr81ns86"
+sha256 = "1zlzbai0v7rcrzyxjxx4k07ddlf7dc2gikc4hyxwvg30kf2h17c0"
 synopsis = "posix-utils"
-version = "2.1.6"
+version = "2.1.7"
 
 [postgresql]
 dependencies = ["sql-null", "srfi-1", "srfi-13", "srfi-69"]
@@ -1014,6 +1210,13 @@ sha256 = "1kq92lh793554ily3xab91ww6vy0glwzm4f30n3hvhihmakzl4zr"
 synopsis = "The Prometheus Object System."
 version = "1.0.1"
 
+[pserializer]
+dependencies = ["srfi-69", "chicken-blob"]
+license = "bsd"
+sha256 = "0srhjhbj1nrhnbcsh37382msihyx8vv2dq2zpkrsgr5zsqwmhmdw"
+synopsis = "Portable serializer with SRFI-4, hash-table and compression support"
+version = "1.0"
+
 [pseudo-meta-egg-info]
 dependencies = ["spiffy", "uri-common", "svn-client"]
 license = "public-domain"
@@ -1105,6 +1308,13 @@ sha256 = "1v6xpkd6s5y6svg106v721an27js7cz5cl2h9y88pmchhvl066mm"
 synopsis = "Compatibility library for old regular expression API"
 version = "2.1"
 
+[rfc3339]
+dependencies = ["matchable", "regex", "srfi-99"]
+license = "bsd"
+sha256 = "196c5n0v38567xk7vfpyyqalgs6cjj2nvvvjlv645x0p5zdc5li0"
+synopsis = "RFC3339 datetime parser"
+version = "0.1.4"
+
 [ripemd]
 dependencies = ["message-digest-primitive"]
 license = "bsd"
@@ -1150,9 +1360,9 @@ version = "0.31"
 [scsh-process]
 dependencies = ["srfi-18", "srfi-69"]
 license = "bsd"
-sha256 = "0qzhcyx0v88sdrvzrz21c87zqp7csmri6825j6sgd0k6xpsnv5sg"
+sha256 = "1ar2ca54kc94c7scbhyx62ah98nhqax2cn6q36f7j9m1wqgc7ck4"
 synopsis = "A reimplementation for CHICKEN of SCSH's process notation."
-version = "1.7.1"
+version = "1.7.2"
 
 [sendfile]
 dependencies = ["memory-mapped-files"]
@@ -1273,6 +1483,13 @@ sha256 = "0qb5pcq0n06mswyy06ckqfngsxgf7hq8l3vwfjyfm7f8dgffbbha"
 synopsis = "Lists of symbols as sets"
 version = "0.1"
 
+[smtp]
+dependencies = ["matchable", "datatype", "utf8", "abnf"]
+license = "gpl-3"
+sha256 = "115w1pby8k1wajdj44k3sis5j9zqif1y0b7ldbn385d77kgpydcb"
+synopsis = "Parser combinators and state machine for Simple Mail Transfer Protocol (RFC 5321)."
+version = "5.3"
+
 [sparse-vectors]
 dependencies = ["srfi-1", "record-variants"]
 license = "bsd"
@@ -1294,6 +1511,13 @@ sha256 = "0bklc2d267ihkhsr263s6pzbb6dm30jjy8vyjy8pny7pbbpr6sqq"
 synopsis = "Easy access to variables from HTTP requests"
 version = "0.20"
 
+[spiffy-uri-match]
+dependencies = ["uri-match", "spiffy", "uri-common", "intarweb"]
+license = "bsd"
+sha256 = "00hbv8fjhz3pin37kax3fwwf8fm2y3bavy943b2ix66g5frjicb5"
+synopsis = "uri-match integration for spiffy"
+version = "1.0"
+
 [spiffy]
 dependencies = ["intarweb", "uri-common", "uri-generic", "sendfile", "srfi-1", "srfi-13", "srfi-14", "srfi-18"]
 license = "bsd"
@@ -1315,6 +1539,13 @@ sha256 = "1s0m7ajjyif3r6nvsjphhykgd2wlsa6j7jsmfhy7s6sc47cddznj"
 synopsis = "SRFI-1 list library"
 version = "0.5.1"
 
+[srfi-105]
+dependencies = ["srfi-13", "srfi-1", "srfi-123", "matchable"]
+license = "mit"
+sha256 = "1h4vz2mzlj2vh1pbzp80nd97zi7kljr6s9viwzlflcjkvp67camm"
+synopsis = "SRFI-105 - curly infix expressions"
+version = "0.1.8"
+
 [srfi-113]
 dependencies = ["r7rs", "srfi-69", "srfi-128"]
 license = "bsd"
@@ -1343,6 +1574,13 @@ sha256 = "0dgxh0ws0by7nd03cn3fbzlhh1i67li8y2ymrq2q34f56gsxg9av"
 synopsis = "SRFI-117: Mutable Queues"
 version = "2.0.0"
 
+[srfi-123]
+dependencies = ["srfi-1", "srfi-69", "srfi-99", "box", "r7rs"]
+license = "mit"
+sha256 = "19sadixfi42r7gixm4hd8pzgy5fi6m3nswghki8fqjqhvr7hcv0k"
+synopsis = "SRFI-123 - Generic accessor and modifier operations"
+version = "0.3.0"
+
 [srfi-127]
 dependencies = []
 license = "bsd"
@@ -1465,9 +1703,9 @@ version = "1.1.0"
 [srfi-179]
 dependencies = ["srfi-1", "srfi-133", "srfi-160"]
 license = "mit"
-sha256 = "1lyl21nw9z44k90z8yfy21rqpc9sbs7kdlhpjik2bnmzsspcgd90"
+sha256 = "1i9wh4ajlmfi32hk03ymwqvcckvdfl9a0b86n9lrfg61wx3in8ls"
 synopsis = "SRFI-179: Nonempty Intervals and Generalized Arrays (Updated)"
-version = "0.3.0"
+version = "0.3.1"
 
 [srfi-18]
 dependencies = []
@@ -1644,12 +1882,19 @@ sha256 = "09wagrva2k6jydp6wpd7s7yz5azdlpm09zdfhzkh7ryfsqzc7c6d"
 synopsis = "Homogeneous and heterogeneous arrays"
 version = "1.0.1"
 
+[srfi-64]
+dependencies = []
+license = "srfi"
+sha256 = "1a1zj7ifgcccgfc4rkrv9a8l53nhx1cwyz6p7cypkkis0pniyxfw"
+synopsis = "SRFI 64: A Scheme API for test suites"
+version = "1.0.7"
+
 [srfi-69-weak]
 dependencies = []
 license = "bsd"
-sha256 = "1vhhsprnh3f0sfwwnpjpkcd2hy5izgyf3k3pk0aj321v8gc6h883"
+sha256 = "13zb2jbwk4g9dr6v0f46j7v60ns6kh9ggprbd32957x2ndpqzca9"
 synopsis = "SRFI-69/90 hash-table library (w/ weak references)"
-version = "2.3.1"
+version = "2.3.3"
 
 [srfi-69]
 dependencies = []
@@ -1707,6 +1952,13 @@ sha256 = "0hfab6sa11jsdjnsq9nlvs8yxy8hjbgizjwxkrpwlwbk91i2x6qx"
 synopsis = "String Utilities"
 version = "3.6.1"
 
+[stty]
+dependencies = ["foreigners", "srfi-69"]
+license = "bsd"
+sha256 = "1f7niwywlja5md80qgxcr7g1flzzqg0gwmh8vpkzw6mg1syd3iwx"
+synopsis = "stty-style interface to termios"
+version = "1.0"
+
 [svn-client]
 dependencies = []
 license = "public-domain"
@@ -1763,6 +2015,20 @@ sha256 = "0rn0qw9qfzc08qlj23ci82d8f8fajwqhkba0pc8kfh60yx7saqaj"
 synopsis = "Synchronization Forms"
 version = "3.3.13"
 
+[tabular]
+dependencies = ["srfi-1", "srfi-127", "utf8", "matchable", "regex"]
+license = "gpl-3"
+sha256 = "0ih1fgjdw8kw7qw8yfmf133prx8201bl2yyz02a14gx81skx9yk2"
+synopsis = "Parsing and formatting of tabular text data such as comma- and delimiter-separated values (CSV and DSV)."
+version = "1.5"
+
+[tcprepl]
+dependencies = ["srfi-18"]
+license = "bsd"
+sha256 = "0fvfms9n707nxry4a58pwy17pijffsam5dkcmvbxkcfp5dvw9mdb"
+synopsis = "Simple networked REPL over TCP"
+version = "6.1.0"
+
 [test-new-egg]
 dependencies = ["henrietta-cache", "salmonella", "srfi-1"]
 license = "bsd"
@@ -1798,13 +2064,6 @@ sha256 = "00qwa5vxd7yfn371qrsr9ihv2kkvs15017gdivlc3ynizwwdhgbc"
 synopsis = "Thread Utilities"
 version = "2.3.0"
 
-[tcprepl]
-dependencies = ["srfi-18"]
-license = "bsd"
-sha256 = "q9XEdyvXsdnXrmy2UpV2TsZ7gucXFUV87vaAY5Oubjs="
-synopsis = "Simple networked REPL over TCP"
-version = "6.1.0"
-
 [tick]
 dependencies = ["commands", "optimism", "simple-logger", "simple-sha1", "srfi-1", "srfi-13", "xdg-basedir"]
 license = "bsd"
@@ -1826,12 +2085,19 @@ sha256 = "1ikwnwfjbwizlvydi48s0qqz175p7lnrwkbk8r69jw0aid9vil9q"
 synopsis = "Resource w/ Timeout"
 version = "2.4.4"
 
+[tiny-prolog]
+dependencies = ["srfi-69"]
+license = "bsd"
+sha256 = "17a2h1k7zva039rw5qwv1m9i4j9dm355xmbm35ypz0mswifzsgbx"
+synopsis = "Tiny PROLOG interpreter."
+version = "2.2"
+
 [tkgui]
 dependencies = ["srfi-1", "srfi-13", "srfi-14", "nutils"]
 license = "bsd-2"
-sha256 = "0bdwcc0qq76nirk1s9dbl0x4inbrik4xfhh93289wra7kjcb3w3s"
+sha256 = "00fgngqy7m5kgkf6l5i7mg11dd4hv8yjvpbggkfj67j5pmgqlvpr"
 synopsis = "A Scheme/TclTk GUI build tool"
-version = "v0.8.8.5"
+version = "v0.8.8.9"
 
 [totp]
 dependencies = ["hmac", "sha1", "sha2", "openssl", "datatype", "uri-common"]
@@ -1861,6 +2127,13 @@ sha256 = "1f7ykc0gjxh2i1ci027gyjm9gdqifpcniplxbd2gvm58sfxq1kmp"
 synopsis = "A trie (prefix tree) implementation"
 version = "3"
 
+[typeclass]
+dependencies = ["srfi-1", "matchable"]
+license = "mit"
+sha256 = "1idkjayi69l423ryg9j5wms673yy2qzkpyzv0lg5js2pg2bf98pa"
+synopsis = "Type classes"
+version = "1.6"
+
 [typed-records]
 dependencies = ["defstruct"]
 license = "bsd"
@@ -1889,6 +2162,13 @@ sha256 = "0npnmr0v32k0zpr87jswhwipm973bsvz67rsq96n7bh9a6ixylxm"
 synopsis = "URI generic syntax (RFC 3986) parsing and manipulation."
 version = "4.0"
 
+[uri-match]
+dependencies = ["uri-common"]
+license = "bsd"
+sha256 = "1d12khi6avzwb3kv7xi107iqs4lkjr0dz6nlgj6sl70qya3f1bsx"
+synopsis = "A flexible URI matcher"
+version = "1.0"
+
 [utf8]
 dependencies = ["srfi-13", "srfi-14", "regex"]
 license = "bsd"
diff --git a/pkgs/development/compilers/chicken/6/overrides.nix b/pkgs/development/compilers/chicken/6/overrides.nix
index b48611f1835b..3b855657e157 100644
--- a/pkgs/development/compilers/chicken/6/overrides.nix
+++ b/pkgs/development/compilers/chicken/6/overrides.nix
@@ -32,11 +32,26 @@ in
     old:
     (addToBuildInputs (lib.optional stdenv.hostPlatform.isDarwin pkgs.libiconv) old)
     // lib.optionalAttrs stdenv.hostPlatform.isDarwin (addToCscOptions "-L -liconv" old);
+  cairo = addToBuildInputsWithPkgConfig pkgs.cairo;
   espeak = addToBuildInputsWithPkgConfig pkgs.espeak-ng;
   ezxdisp = addToBuildInputsWithPkgConfig pkgs.libx11;
   icu = addToBuildInputsWithPkgConfig pkgs.icu;
+  lazy-ffi = addToBuildInputs pkgs.libffi;
   # The egg bundles the leptonica headers it needs, but not the library.
   leptonic = addToBuildInputs pkgs.leptonica;
+  leveldb = addToBuildInputs pkgs.leveldb;
+  mpi =
+    old:
+    (addToBuildInputs pkgs.openmpi old)
+    // {
+      preBuild = ''
+        mkdir -p $NIX_BUILD_TOP/mpi-dir
+        ln -sf ${lib.getDev pkgs.openmpi}/include $NIX_BUILD_TOP/mpi-dir/include
+        ln -sf ${lib.getLib pkgs.openmpi}/lib $NIX_BUILD_TOP/mpi-dir/lib
+        export MPI_DIR=$NIX_BUILD_TOP/mpi-dir
+      '';
+      env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+    };
   openssl = addToBuildInputs pkgs.openssl;
   postgresql = addToBuildInputsWithPkgConfig pkgs.libpq;
 
@@ -79,6 +94,20 @@ in
   nutils = brokenOnDarwin;
   tkgui = brokenOnDarwin;
 
+  # "Error: extension is not targeted for this system: \"inotify\""
+  inotify = brokenOnDarwin;
+  # fatal error: 'omp.h' file not found
+  fusion-arrays = brokenOnDarwin;
+  # fatal error: 'mqueue.h' file not found
+  posix-mq = brokenOnDarwin;
+  # ld: library not found for -lrt
+  posix-shm = brokenOnDarwin;
+
+  # pdf-font.scm imports srfi-69, which is no longer a builtin unit in CHICKEN 6.
+  pdf = broken;
+  # Unresolved identifiers: the egg is not CHICKEN 6 compatible.
+  spiffy-uri-match = broken;
+
   # feathers is implemented in Tcl and its .egg declares no source for the
   # program it builds, so chicken-install falls back to a feathers.scm that the
   # tarball does not contain. It only fails here because the egg is built and
diff --git a/pkgs/development/compilers/chicken/common/eggDerivation.nix b/pkgs/development/compilers/chicken/common/eggDerivation.nix
index 864ba2a27922..cf7b7ec97469 100644
--- a/pkgs/development/compilers/chicken/common/eggDerivation.nix
+++ b/pkgs/development/compilers/chicken/common/eggDerivation.nix
@@ -92,10 +92,10 @@ in
 
     dontConfigure = true;
 
-    meta = {
+    meta = (args.meta or { }) // {
       inherit (chicken.meta) platforms;
-    }
-    // args.meta or { };
+      maintainers = lib.lists.unique ((args.meta.maintainers or [ ]) ++ chicken.meta.maintainers);
+    };
   }
   // removeAttrs args [
     "name"
