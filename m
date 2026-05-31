From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chickenPackages.chickenEggs: update
Date: Sun, 31 May 2026 13:14:59 +0000
Message-ID: <526363.patch.02190b58d4f4@nixpkgs.nixlore.dev>
In-Reply-To: <526363@nixpkgs.nixlore.dev>
References: <526363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526363/commits/02190b58d4f43b519ab51857d55264eb4938e97e
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/chicken/5/default.nix           |   2 +
 .../development/compilers/chicken/5/deps.toml | 199 ++++++++++--------
 .../compilers/chicken/5/overrides.nix         |   1 +
 3 files changed, 113 insertions(+), 89 deletions(-)

diff --git a/pkgs/development/compilers/chicken/5/default.nix b/pkgs/development/compilers/chicken/5/default.nix
index 650a05042981..2cfcc1c3cf03 100644
--- a/pkgs/development/compilers/chicken/5/default.nix
+++ b/pkgs/development/compilers/chicken/5/default.nix
@@ -9,6 +9,8 @@ let
   # these invalid dependencies.
   invalidDependencies = [
     "srfi-4"
+    "cond-expand"
+    "http-curl"
   ];
 in
 lib.makeScope newScope (self: {
diff --git a/pkgs/development/compilers/chicken/5/deps.toml b/pkgs/development/compilers/chicken/5/deps.toml
index 8652d50b20a4..5a6d3d7ff2ec 100644
--- a/pkgs/development/compilers/chicken/5/deps.toml
+++ b/pkgs/development/compilers/chicken/5/deps.toml
@@ -345,9 +345,9 @@ version = "2.13.20191214-0"
 [box]
 dependencies = []
 license = "bsd"
-sha256 = "1nnnb28bkmv3hc19jhvc4mvd56y6wqxd9izwhwx4g9f7jgk9xamb"
+sha256 = "0pmdnj4rp2fvd02yjcsf4l81k41yab3xhij3yhxqnzh3sbmz46gi"
 synopsis = "Boxing"
-version = "3.9.0"
+version = "3.9.1"
 
 [breadcrumbs]
 dependencies = ["srfi-1"]
@@ -359,16 +359,16 @@ version = "1.2"
 [breadline]
 dependencies = ["apropos", "srfi-18"]
 license = "gpl-3"
-sha256 = "1rvffygravnaw5sns03qfn28zznvamprfhmzgscjfpck1j4x6ylc"
+sha256 = "02x0f26rdaypw21wisz0c38j08pp18rrh77bxxxqyysrc2fws7xl"
 synopsis = "Bindings to readline"
-version = "1.0.2"
+version = "1.0.3"
 
 [brev-separate]
 dependencies = ["matchable", "miscmacros", "srfi-1", "srfi-69"]
 license = "bsd-1-clause"
-sha256 = "1ak9n8rdccnkhg8bnin7j4wqqj15wjp7r1mjc7z9627zas9jsj8w"
+sha256 = "1p9vl0s79jird242ngsfcwng7lpanvk12x50gqzl4s41kqh5569g"
 synopsis = "Hodge podge of macros and combinators"
-version = "1.99"
+version = "1.100"
 
 [brev]
 dependencies = ["anaphora", "brev-separate", "clojurian", "combinators", "define-options", "dwim-sort", "fix-me-now", "acetone", "html-parser", "match-generics", "http-client", "matchable", "miscmacros", "scsh-process", "sequences", "srfi-1", "srfi-42", "srfi-69", "strse", "sxml-serializer", "sxml-transforms", "sxpath", "tree", "uri-common"]
@@ -429,9 +429,9 @@ version = "0.3.5"
 [char-set-literals]
 dependencies = ["srfi-14"]
 license = "bsd"
-sha256 = "1im25d5wvw7c913k5rq7axq457mg6z4yg64mk74g95x5r177x45i"
+sha256 = "08hq0j302kv2z26hmbvljip8cw4s6wbrmh8a4a53g68fpbcprbbw"
 synopsis = "A reader extension providing Gauche style literals for SRFI-14 char-sets"
-version = "0.4"
+version = "0.5"
 
 [check-errors]
 dependencies = []
@@ -492,9 +492,9 @@ version = "0.3.1"
 [chicken-doc]
 dependencies = ["matchable", "fmt", "sxml-transforms", "srfi-1", "srfi-13", "srfi-69"]
 license = "bsd"
-sha256 = "1p7i5dsi9x8kfchh3xdw9ww9pz2p861v8vynqzwmbclpqjrspllh"
+sha256 = "1shad3vwpy5nrnzq95xi4vjh3b1vbmxsp0qsv5bgy6npbs7p0sx7"
 synopsis = "Explore Chicken documentation locally"
-version = "0.7.0"
+version = "0.7.1"
 
 [chicken-update]
 dependencies = ["srfi-1", "http-client", "uri-common", "getopt-long"]
@@ -590,9 +590,9 @@ version = "1.23"
 [commands]
 dependencies = []
 license = "bsd"
-sha256 = "13y49vrkd9rs98s9fk10g8w056xb9nnqxwn1372sayw64789i3ib"
+sha256 = "1gxhsw7bwakwds18yd2j3653fdh63xwpi25jnzwshvmzw57himsq"
 synopsis = "Helpers for programs that dispatch commands"
-version = "1.0.0"
+version = "1.0.1"
 
 [comparse]
 dependencies = ["lazy-seq", "trie", "matchable", "srfi-1", "srfi-13", "srfi-14", "srfi-69"]
@@ -639,9 +639,9 @@ version = "2.3.2"
 [coops]
 dependencies = ["matchable", "miscmacros", "record-variants", "srfi-1"]
 license = "bsd"
-sha256 = "1gzrjb4dj66c9nca6yychbamcslgip0qy2hzfk2v0a41251kl1q5"
+sha256 = "0b255m8h3xf0av4zjy1vkfxfdrwlrlzpyds0l4v0c5j7jwxzcka5"
 synopsis = "A featureful object system"
-version = "1.4"
+version = "1.5"
 
 [crc]
 dependencies = []
@@ -1063,6 +1063,13 @@ sha256 = "1ywgjrhkr45837xf5vnb2i3aacby7yjkhm62drdf70c09za860dd"
 synopsis = "Filesystems in Userspace"
 version = "0.1.1"
 
+[fusion-arrays]
+dependencies = ["datatype", "matchable", "random-mtzig", "srfi-69"]
+license = "gpl-3"
+sha256 = "0cycj2fhpgn50yjgy6f8jacq4g9b3nknmnv7rfb25f4c14xx2c7w"
+synopsis = "Fusion arrays."
+version = "1.0"
+
 [futures]
 dependencies = ["srfi-18"]
 license = "bsd"
@@ -1115,9 +1122,9 @@ version = "0.2.3"
 [generalized-arrays]
 dependencies = ["r7rs", "srfi-128", "srfi-133", "srfi-143", "srfi-160", "srfi-253", "transducers"]
 license = "bsd-3"
-sha256 = "0j4spxk36llwxkwdlvb3ljr78v2bd1mknn3pcdw80mh4s2ampapw"
+sha256 = "0h1bkgz4a8pp8sm6dc022v4ygzxfff8zhpk91bkrhj5vv6wvnnzc"
 synopsis = "Provides generalized arrays, intervals, and storage classes for CHICKEN Scheme."
-version = "2.2.2"
+version = "2.3.0"
 
 [generics]
 dependencies = ["simple-cells"]
@@ -1147,6 +1154,13 @@ sha256 = "07q0c0d8lvsxly4bwifhwmm1cizz9nx5r8p9zbkb9vi6xfd5xfi3"
 synopsis = "Utilities for getopt-long"
 version = "1.2.1"
 
+[ggplot]
+dependencies = ["srfi-1", "datatype", "matchable", "yasos", "statistics", "cairo"]
+license = "gpl-3"
+sha256 = "1cmyz3qbc4l3pci34kjx7nnx0hb8va4hi9vsn1v2bmaidlflqdpn"
+synopsis = "A declarative plotting system based on Grammar of Graphics."
+version = "1.2"
+
 [git]
 dependencies = ["srfi-69", "foreigners", "module-declarations", "srfi-1"]
 license = "bsd"
@@ -1458,9 +1472,9 @@ version = "0.4"
 [ipfs]
 dependencies = ["http-client", "intarweb", "medea", "srfi-1", "srfi-13", "srfi-189", "srfi-197", "uri-common"]
 license = "unlicense"
-sha256 = "07dknmklg035wr5yqqjnghv162dfdryr87xilrkrwpg88v1wzrs4"
+sha256 = "0fyb1nja398fb7gisfy3j7nrhky424kjipakyhi0fy5yrhpgkfrb"
 synopsis = "IPFS HTTP API for Scheme"
-version = "0.0.22"
+version = "0.0.24"
 
 [irc]
 dependencies = ["matchable", "regex", "srfi-1"]
@@ -1563,9 +1577,9 @@ version = "0.3"
 [lay]
 dependencies = []
 license = "bsd"
-sha256 = "09f0fd9gcv9yrl81vh9bfh1ywda9gljpa48w3vvmya0aknh1x05q"
+sha256 = "0x924nms0wmn167vbay49zqbkfc7sxycjn3bkhvm3qv1ds738f8n"
 synopsis = "Lay eggs efficiently"
-version = "0.3.4"
+version = "0.4.0"
 
 [lazy-ffi]
 dependencies = ["bind", "srfi-1", "srfi-69"]
@@ -1612,16 +1626,16 @@ version = "8.2"
 [libyaml]
 dependencies = ["varg"]
 license = "mit"
-sha256 = "1wj0gmry0jj1ni50grkh96a56pc0fgal26djlzk6h0qxb9cb58k1"
-synopsis = "A yaml parser based on libyaml"
-version = "1.0.3"
+sha256 = "1y1d8sps54iba6zi6lkmxvmxzl97m4cmw2jlg3r3hnpmf0px5ppb"
+synopsis = "A yaml parser based on libfyaml"
+version = "2.0.1"
 
 [linenoise]
 dependencies = []
 license = "bsd"
-sha256 = "0is9j6hq6nmnsrn2g01ssxg8hwndc3y6fx02hsvfdsqqzj8qzjvr"
+sha256 = "0783nlbzcmznv7px1lvi65spfc6sgjykmm4h808zy8hq97vc74cp"
 synopsis = "A minimal, zero-config, BSD licensed, readline replacement."
-version = "1.0"
+version = "1.1"
 
 [list-comprehensions]
 dependencies = []
@@ -1633,9 +1647,9 @@ version = "1.2.1"
 [list-utils]
 dependencies = ["utf8", "srfi-1", "check-errors"]
 license = "bsd"
-sha256 = "0bqfp9i10mrz5zs1mh2x7pgcp980qq9l31krxz37j619d1s5q807"
+sha256 = "0n8b2mfpspn5nyh182n1n3h2x2wpiy3v7188pl8icsivfbsidli5"
 synopsis = "list-utils"
-version = "2.8.0"
+version = "2.10.2"
 
 [live-define]
 dependencies = ["matchable"]
@@ -1654,9 +1668,9 @@ version = "1.2"
 [llm]
 dependencies = ["medea", "base64", "uri-common", "http-client", "intarweb", "openssl", "srfi-1", "srfi-13", "logger"]
 license = "bsd-3-clause"
-sha256 = "15xf195jkjk1lkn6xkr455h3nkmvllpmwpcsl1b0xd5jdqnwly75"
+sha256 = "0czgrk4mbz7drap7y27lign0ivx1jxp8q0cazgcwi2ahv6szlwxm"
 synopsis = "Provider-agnostic LLM chat API client with tool calling support"
-version = "0.0.6"
+version = "0.0.9"
 
 [llrb-syntax]
 dependencies = []
@@ -1703,9 +1717,9 @@ version = "1.0.1"
 [logger]
 dependencies = ["srfi-1", "medea"]
 license = "bsd-3-clause"
-sha256 = "0k85w08p1b6r2gdrqcrgczc3qpg64rw49ch2i76apzdxl088fijm"
+sha256 = "1g35cfmmgfwxawna7xf3p9k4a8ix6gy6z4q1424yd1b3jq0smdv2"
 synopsis = "Simple structured logging with per-module level control"
-version = "0.0.2"
+version = "0.0.6"
 
 [loop]
 dependencies = ["srfi-1"]
@@ -1721,6 +1735,13 @@ sha256 = "0ihnsnjr2mfac2z053ra5167791c3jzz11wvj1fz2jz688pdr6rg"
 synopsis = "A pure Chicken Markdown parser"
 version = "3"
 
+[lru-cache]
+dependencies = ["srfi-69", "matchable"]
+license = "lgpl-3.0-or-later"
+sha256 = "0njhx57p269k4xwmmf6z27dz0npkmynb1lckrvr6nmk02cf3yink"
+synopsis = "Least recently used (LRU) cache"
+version = "0.1.0"
+
 [lsp-server]
 dependencies = ["apropos", "chicken-doc", "json-rpc", "nrepl", "r7rs", "srfi-1", "srfi-18", "srfi-69", "srfi-133", "srfi-180", "uri-generic", "utf8"]
 license = "mit"
@@ -1801,9 +1822,9 @@ version = "1.2"
 [math-utils]
 dependencies = ["memoize", "miscmacros", "srfi-1", "vector-lib"]
 license = "public-domain"
-sha256 = "0k5gb9jmcjyf29icdyf81956x70df15fxmb0rb0vz3ysl5spw49q"
+sha256 = "0nz990k27g2dizd1l5xqpsfbzggy8i76dgb3lma0pyfzijj0gdjf"
 synopsis = "Miscellaneous math utilities"
-version = "1.14.1"
+version = "1.15.0"
 
 [math]
 dependencies = ["srfi-1", "r6rs-bytevectors", "miscmacros", "srfi-133", "srfi-42"]
@@ -1920,9 +1941,9 @@ version = "0.3.4"
 [micro-stats]
 dependencies = ["srfi-1", "sequences", "sequences-utils"]
 license = "gplv3"
-sha256 = "1xwf5jqrbsl8xsnp497lzxc8vdabc98za9lmbnwpi2kyaz4ncw3w"
+sha256 = "1x8gzr8bk0m8pxiyxbnyxpszgd9rksjkij7gkq7scxs8dq3y4liv"
 synopsis = "Easily create micro-stats"
-version = "0.4.1"
+version = "0.6.0"
 
 [mini-kanren]
 dependencies = []
@@ -2060,9 +2081,9 @@ version = "2.0"
 [nitrate]
 dependencies = ["r7rs", "srfi-225"]
 license = "bsd-0-clause"
-sha256 = "0jf95nh4z4b6rrh337v27d7zvpmzcr3r7731cg41vdnxh5w6sji3"
+sha256 = "0n63rhnp6vwrqfi80gqhr1k03ky4xlsx0gzk796pc0296cszbzql"
 synopsis = "Combinator based pattern matching"
-version = "1.0.0"
+version = "2.0.0"
 
 [noise]
 dependencies = ["glls"]
@@ -2100,11 +2121,11 @@ synopsis = "OAuth 1.0, 1.0a, RFC 5849"
 version = "0.3"
 
 [oauthtoothy]
-dependencies = ["schematra", "openssl", "http-client", "intarweb", "uri-common", "medea", "schematra", "schematra-session"]
+dependencies = ["schematra", "openssl", "http-curl", "intarweb", "uri-common", "medea", "schematra", "schematra-session"]
 license = "bsd"
-sha256 = "0i88m3v20w5wjij9m10596aw9a447jhxnl511fkkq6341wvgdgyj"
+sha256 = "04ly7wsbsy79q3n2xkgbsv73clw78yyk98vb77ddnl0r9ssm4vr1"
 synopsis = "Oauth2 support for Schematra"
-version = "0.2.3"
+version = "0.3.1"
 
 [object-evict]
 dependencies = ["srfi-69"]
@@ -2263,9 +2284,9 @@ version = "1.1"
 [posix-regex]
 dependencies = ["r7rs"]
 license = "gpl-3"
-sha256 = "1zswh1d96q24271mkzx7fc8802z9h9bkcb8nmakpf8prl1d2yjvg"
+sha256 = "0ds5i7whn3ivxajc3rhqwnifh1iv4v6gmqakq5aq53x3ngsiz81f"
 synopsis = "A thin wrapper around POSIX regular expression matching"
-version = "0.1.0"
+version = "0.1.3"
 
 [posix-shm]
 dependencies = ["srfi-1", "compile-file"]
@@ -2403,9 +2424,9 @@ version = "1.0"
 [quasiwalk]
 dependencies = ["matchable", "brev-separate"]
 license = "bsd-1-clause"
-sha256 = "1w9lvcqdipsmxzpg8ka7y2yy46vklbzad9lzkml873ijfn23bw27"
+sha256 = "1qackl0nvy93kmrcmz6qpidpjlc2lsi39ps74p1kz8byy10dc7lh"
 synopsis = "A tree map that respects quote, quasiquote, and unquote"
-version = "1.10"
+version = "1.12"
 
 [queues]
 dependencies = []
@@ -2459,9 +2480,9 @@ version = "5.1"
 [raylib]
 dependencies = ["foreigners"]
 license = "mit"
-sha256 = "1d9lx18525iya1lmlrfr43vjn40wiyyy819cfpa1a8z7dxz7lhiq"
+sha256 = "11waq027rpiyxr8h42d51gc0gscscfrva0c237v2gjd5j312bm22"
 synopsis = "Bindings for raylib: A simple and easy-to-use library to enjoy videogames programming"
-version = "1.1.1"
+version = "1.3.0"
 
 [rb-tree]
 dependencies = ["datatype", "matchable", "yasos", "srfi-1"]
@@ -2499,11 +2520,11 @@ synopsis = "Procedural record-type interface"
 version = "1.4"
 
 [redis]
-dependencies = ["r7rs", "srfi-34", "srfi-35", "srfi-69", "srfi-99", "srfi-113", "srfi-128", "srfi-133", "srfi-152", "srfi-158"]
+dependencies = ["srfi-34", "srfi-35", "srfi-69", "srfi-113", "srfi-128", "srfi-152", "srfi-158", "cond-expand"]
 license = "bsd"
-sha256 = "1p3q9216y0ddnghcy83h3xm0vi2qg17kv1v1xff2sfz4mzliy6qf"
+sha256 = "00r0j9dk0ldpjpskk8qm321g46rn0fn6q2i1in38iqn3502pvr1d"
 synopsis = "A Redis client library for Chicken Scheme"
-version = "0.6"
+version = "0.9"
 
 [regex-case]
 dependencies = ["regex"]
@@ -2669,16 +2690,16 @@ version = "0.1.1"
 [schematra-session]
 dependencies = ["message-digest", "hmac", "sha2", "base64", "srfi-69", "schematra"]
 license = "bsd"
-sha256 = "1kq0s713cysj03c0n1piknam3aghvkvjxvphj3r39hgm84ygdm9q"
+sha256 = "0qa3iy3zblfvvgfsbj7b8k8x94kyi084bys31lh4rmvs4f3xwky0"
 synopsis = "Session support for Schematra"
-version = "0.1.0"
+version = "0.1.3"
 
 [schematra]
-dependencies = ["spiffy", "base64", "nrepl", "srfi-1", "srfi-13", "srfi-18", "srfi-69", "chiccup", "medea"]
+dependencies = ["spiffy", "base64", "simple-sha1", "nrepl", "srfi-1", "srfi-13", "srfi-18", "srfi-69", "chiccup", "medea", "multipart-form-data", "logger"]
 license = "bsd"
-sha256 = "0sdjdswgrh6fq5bf1793w6vnc12a1mn406xbiq1rfypf6xmb6077"
+sha256 = "1jf9nafaa2zsmg6r55vslyh0glrp05yq0bja3vbhpxlmfrjdm10l"
 synopsis = "Schematra is a minimalistic web server built on top of spiffy"
-version = "0.4.3"
+version = "0.7.0"
 
 [scheme-indent]
 dependencies = ["srfi-1"]
@@ -2935,9 +2956,9 @@ version = "1.1.4"
 [slib-charplot]
 dependencies = ["utf8", "slib-arraymap", "srfi-63", "slib-compat"]
 license = "artistic"
-sha256 = "1ms4akx76m56ny0p42gzx8nk3fip24kkxg928s9317w7k7nqidih"
+sha256 = "0b7hwfn00sml3dshm8m34kb2vzl6kxyiiv4gsm7qaafnj8mrb6hn"
 synopsis = "The SLIB character plotting library"
-version = "1.3.1"
+version = "1.3.3"
 
 [slib-compat]
 dependencies = ["srfi-1"]
@@ -3173,9 +3194,9 @@ version = "0.2.1"
 [srfi-127]
 dependencies = []
 license = "bsd"
-sha256 = "0gjzz7q7frzd97i9skxragznm3as1423nng3kmgpgk1wmi4jmsi5"
+sha256 = "0cpwkf490ljz51z706c57c67y6fq5saxc9srz1p63rj5i714i9cd"
 synopsis = "SRFI-127: Lazy Sequences"
-version = "1.3"
+version = "1.4"
 
 [srfi-128]
 dependencies = ["srfi-13"]
@@ -3292,9 +3313,9 @@ version = "1.0"
 [srfi-158]
 dependencies = []
 license = "mit"
-sha256 = "02ayjw2rd8p0iiw97z2fvbxaq3v0x48afwsdcc9gahdl5bwvg2qd"
+sha256 = "1v90i460a20czmc0b3wwdmqq99z1a9iwc993bfwff4fc07yy9blj"
 synopsis = "SRFI 158: Generators and Accumulators"
-version = "0.1"
+version = "1.0"
 
 [srfi-160]
 dependencies = ["srfi-128"]
@@ -3348,9 +3369,9 @@ version = "0.1.7"
 [srfi-180]
 dependencies = ["srfi-34", "srfi-35", "srfi-158"]
 license = "bsd"
-sha256 = "14y763q74hrk9lgb21bdymcjinfd9bvf2q4kqm7vzay7ayghhc3x"
+sha256 = "0qx9fj8cijcm6lsch6wqq5l90rw28k8wc97sc2rz50c2z272hnpr"
 synopsis = "A JSON parser and printer that supports JSON bigger than memory."
-version = "1.6.1"
+version = "1.6.2"
 
 [srfi-189]
 dependencies = ["srfi-1", "typed-records"]
@@ -3362,9 +3383,9 @@ version = "1.0.3"
 [srfi-19]
 dependencies = ["srfi-1", "utf8", "srfi-18", "srfi-29", "miscmacros", "locale", "record-variants", "check-errors"]
 license = "bsd"
-sha256 = "07dbqmj40w2p4jja8jl7icv1i626vv1sm5m8r4iql5g2jaby8n8a"
+sha256 = "1ajz2x8ffx5g1gz6qf87v9lmv23i4zs2wkq4gjnpwby2ix3k4sqc"
 synopsis = "Time Data Types and Procedures"
-version = "4.13.0"
+version = "4.13.1"
 
 [srfi-193]
 dependencies = []
@@ -3439,9 +3460,9 @@ version = "0.1"
 [srfi-217]
 dependencies = ["srfi-1", "srfi-143", "typed-records"]
 license = "mit"
-sha256 = "0ynasgp03kqd6nhqmcnp4cjf87p3pkjaqi2x860hma79xsslyp8n"
+sha256 = "1z5fz1sqn7p37ynfc37hssf1n9c0w88yhlwyf2kzrnhygis3f12r"
 synopsis = "SRFI 217: Integer Sets"
-version = "0.2"
+version = "0.3"
 
 [srfi-225]
 dependencies = ["r7rs", "srfi-1", "srfi-128", "srfi-69", "srfi-146"]
@@ -3493,18 +3514,18 @@ synopsis = "SRFI 253: Data (Type-)Checking"
 version = "0.2.0"
 
 [srfi-259]
-dependencies = ["r7rs", "integer-map"]
+dependencies = ["r7rs"]
 license = "mit"
-sha256 = "1sf41jkmmakq7l194fn3zjy6hr0bjx37z3ysiym9za6hg199fnq7"
+sha256 = "0gw7agvxzribc1fmw2qcp6xkym5ph10s1yacx2xf95q415bm8jy5"
 synopsis = "Tagged procedures with type safety (with SRFI-229 compatability)"
-version = "1.1.1"
+version = "2.0.0"
 
 [srfi-27]
 dependencies = ["srfi-1", "vector-lib", "timed-resource", "miscmacros", "check-errors"]
 license = "bsd"
-sha256 = "1bybfg0hv0a1gxb7mdq0q88zdnsmz9fdm27mnnhkhhmy9wh7y49x"
+sha256 = "0ilrj25qv52y7bwgaswhnz6smpfd3gdrkq5i0zpqy0wjxb5ziqbr"
 synopsis = "Sources of Random Bits"
-version = "4.2.4"
+version = "4.3.1"
 
 [srfi-29]
 dependencies = ["srfi-1", "srfi-69", "utf8", "locale", "posix-utils", "condition-utils", "check-errors"]
@@ -3822,11 +3843,11 @@ synopsis = "Parse svnwiki to sxml"
 version = "0.2.14"
 
 [svnwiki2html]
-dependencies = ["qwiki", "svnwiki-sxml", "sxml-transforms", "srfi-1", "srfi-13"]
+dependencies = ["qwiki", "svnwiki-sxml", "sxml-transforms"]
 license = "bsd"
-sha256 = "1bb9w4j7imhr24hp037sk6p0b2mla0fmfcvqdmi5ji5jwzvn9ir0"
+sha256 = "132g33b7340wjb6r190jq42y3vxrhr5qkpl8xsg8f8zzmdymjz2i"
 synopsis = "A program to convert svnwiki syntax to HTML"
-version = "0.0.3"
+version = "0.1.1"
 
 [sxml-modifications]
 dependencies = ["srfi-1", "sxpath"]
@@ -3866,9 +3887,9 @@ version = "2.8.0"
 [synch]
 dependencies = ["srfi-18", "check-errors"]
 license = "bsd"
-sha256 = "09vf7ljkpiiaib8wslpjnabhqw70l6z5aqkp3nx223nqh4qgr8mb"
+sha256 = "1s1vqkma9qambbnbf9bcwa8c1whs1sswal6fj7mwa3nxdqpy5wdb"
 synopsis = "Synchronization Forms"
-version = "3.3.9"
+version = "3.3.13"
 
 [sysexits]
 dependencies = []
@@ -3943,9 +3964,9 @@ version = "1.0.5"
 [test-utils]
 dependencies = ["test"]
 license = "bsd"
-sha256 = "0fbhxs81s5y4sfinkipqymhxcw8z5p25ffy9cw9dzf3g82a4gv1w"
+sha256 = "1yl7pjyvz55ih1gv2zkzhv0fp9jjwas3akmyx3zncvqaqcwp38hk"
 synopsis = "Test Utilities (for test egg)"
-version = "1.6.1"
+version = "1.7.0"
 
 [test]
 dependencies = []
@@ -4018,11 +4039,11 @@ synopsis = "tracing and breakpoints"
 version = "2.0"
 
 [transducers]
-dependencies = ["r7rs", "srfi-128", "srfi-143", "srfi-146", "srfi-160", "srfi-253"]
+dependencies = ["r7rs", "srfi-128", "srfi-143", "srfi-160", "srfi-253"]
 license = "mit"
-sha256 = "00phm1lsc0k3fxcyvfjvdpfjxrcl67djm3794p8bdx7jd3gvhgln"
+sha256 = "1621bw4y122dvl0xh6pswna3c793gaqwwb9d4iswjfzs8xcz8f4n"
 synopsis = "Transducers for working with foldable data types."
-version = "0.8.0"
+version = "0.10.0"
 
 [transmission]
 dependencies = ["http-client", "intarweb", "medea", "r7rs", "srfi-1", "srfi-189", "uri-common"]
@@ -4153,9 +4174,9 @@ version = "1.0"
 [utf8]
 dependencies = ["srfi-69", "iset", "regex"]
 license = "bsd"
-sha256 = "0vpf2vw4k7b1f7afgminnvkgiq9m973rxi1w2y63jgg8vr7i027p"
+sha256 = "1054744fvfzgd1fpzjwb11h2cbmpff5khfh37a987c7d7hh4106s"
 synopsis = "Unicode support"
-version = "3.6.3"
+version = "3.6.4"
 
 [uuid-lib]
 dependencies = ["record-variants"]
@@ -4181,9 +4202,9 @@ version = "0.15"
 [varg]
 dependencies = []
 license = "mit"
-sha256 = "1v9j09q76prls2vq8s6yfrwzvw50fb1mi6id8dp1kc6jfkiqi2qg"
+sha256 = "0lig5acswmfmhfxin6j0jyg77rksjnla6fccwx93xicw5mhbj3ws"
 synopsis = "A template for defining dynamic arguments procedure"
-version = "1.0.2"
+version = "1.1.2"
 
 [vector-lib]
 dependencies = []
@@ -4291,11 +4312,11 @@ synopsis = "A gzip (RFC1952) compression and decompression library"
 version = "2.0"
 
 [zlib]
-dependencies = ["foreigners", "miscmacros"]
-license = "gpl-3"
-sha256 = "0m3kkspj2l4ssl82gx058h747xmbhm66cxc1z0908b0pjkw5byx7"
+dependencies = []
+license = "zlib"
+sha256 = "125cg3nvm17v0iam4a79gldlxck64m5ih7wd1h9bnzx3zqcxxc6m"
 synopsis = "Bindings for zlib"
-version = "0.7.0"
+version = "0.8.0"
 
 [zmq]
 dependencies = ["srfi-1", "srfi-13", "srfi-18", "foreigners"]
diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
index 519446ea9959..90e483195687 100644
--- a/pkgs/development/compilers/chicken/5/overrides.nix
+++ b/pkgs/development/compilers/chicken/5/overrides.nix
@@ -331,6 +331,7 @@ in
   hypergiant = broken;
   iup = broken;
   kiwi = broken;
+  libyaml = broken;
   lmdb-ht = broken;
   mpi = broken;
   oauthtoothy = broken;
