From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chickenPackages_6.chickenEggs: update
Date: Fri, 13 Nov 2026 16:43:16 +0000
Message-ID: <587760.patch.bdbd67c1f258@nixpkgs.nixlore.dev>
In-Reply-To: <587760@nixpkgs.nixlore.dev>
References: <587760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587760/commits/bdbd67c1f25835746514af859a93ce895eba575a
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also makes fixes where relevant in overrides.nix for these eggs.
---
 .../development/compilers/chicken/6/deps.toml | 323 +++++++++++++++---
 .../compilers/chicken/6/overrides.nix         |  58 +++-
 2 files changed, 326 insertions(+), 55 deletions(-)

diff --git a/pkgs/development/compilers/chicken/6/deps.toml b/pkgs/development/compilers/chicken/6/deps.toml
index b40b8b3c14f5..b70a6476538b 100644
--- a/pkgs/development/compilers/chicken/6/deps.toml
+++ b/pkgs/development/compilers/chicken/6/deps.toml
@@ -27,6 +27,13 @@ sha256 = "0fysxc8jxx13cqzwpbhsbr2cldbifhzicsgk69zipc8gp1hndmgm"
 synopsis = "'advise' functionality"
 version = "0.5"
 
+[aes]
+dependencies = []
+license = "bsd"
+sha256 = "0ri6jc9q0b0jr8lb3yws35qgycsjjs3qsai0j09yv0kj7b7hxkqy"
+synopsis = "A self-contained implementation of the AES / Rijndael encryption algorithm"
+version = "1.6"
+
 [amb]
 dependencies = ["srfi-1"]
 license = "bsd"
@@ -48,12 +55,19 @@ sha256 = "0vcf0x7xc89r9zfjg2lvpq1801adrkb3a3fm4k2gp30w4szzx03n"
 synopsis = "System-BLAS-based backend for array-morphisms."
 version = "1.0"
 
+[array-morphisms-crunch]
+dependencies = ["crunch", "array-morphisms"]
+license = "lgpl-3"
+sha256 = "135zya0iapg6dz5rjl4g4g6p9p0r5x68afmgkc3symkd7m0lr6iz"
+synopsis = "Crunch-based array-morphisms kernels for BLAS, activation, convolution and optimizer."
+version = "1.1"
+
 [array-morphisms]
 dependencies = ["srfi-1", "srfi-4", "srfi-69", "datatype", "matchable", "random-mtzig"]
 license = "lgpl-3"
-sha256 = "0h81mkzcvpd9ifidmin6imdcipvczc73q7q5jvlh8c4zjncks6md"
+sha256 = "1vds4ryw3ai5qfdx09pm5fvs9jym0gxw0a34idnz34xdf82g93nj"
 synopsis = "Structure-preserving transformations between arrays."
-version = "1.2"
+version = "2.1"
 
 [autocompile]
 dependencies = ["matchable"]
@@ -79,9 +93,9 @@ version = "0.4"
 [awful]
 dependencies = ["json", "http-session", "spiffy", "spiffy-cookies", "spiffy-request-vars", "sxml-transforms", "srfi-1", "srfi-13", "srfi-69"]
 license = "bsd"
-sha256 = "08s45r046mn9cdhj6zs4vxypg8v9knxsaqdmwlrww5wng6hh72kl"
+sha256 = "1m9sdpny6925rd9whc8qgwm579szjc654i3cc4vbp1xsf0qihig5"
 synopsis = "awful provides an application and an extension to ease the development of web-based applications."
-version = "1.0.4"
+version = "1.0.5"
 
 [base64]
 dependencies = ["srfi-13"]
@@ -135,9 +149,9 @@ version = "5.2"
 [bloom-filter]
 dependencies = ["iset", "message-digest-primitive", "message-digest-type", "message-digest-utils", "check-errors", "record-variants"]
 license = "bsd"
-sha256 = "1abij9zc9h3b3n4ilfhmxxgkscp5qfdyi05q4lhhimasfyv65c6x"
+sha256 = "0fnf2m1x1qn4mipnj1rhydg2h99av2wv5jnb7lgncqiwi83qw56r"
 synopsis = "Bloom Filter"
-version = "2.5.1"
+version = "2.6.0"
 
 [box]
 dependencies = []
@@ -188,12 +202,33 @@ sha256 = "10pqmjrxw7ijcmz8r5ayb7y4bc856lr9k7a5lhqxn8k5fh6z184b"
 synopsis = "Chicken bindings for Cairo, a vector graphics library"
 version = "1.3"
 
+[cbor]
+dependencies = ["srfi-69", "datatype", "chicken-blob"]
+license = "mit"
+sha256 = "0qvisy7aw3dsb8np90lab5fxy9x6dxl7mdzjhv7qhgpksb4a7gkx"
+synopsis = "Concise Binary Object Representation (RFC 8949) with typed arrays (RFC 8746)"
+version = "1.0"
+
+[chalk-bin]
+dependencies = ["getopt-long", "matchable", "svnwiki-sxml", "srfi-1"]
+license = "bsd"
+sha256 = "1my7cy04dwq4h6rvxyy8ph58fwz9s9qc8kbd0mz78mxp0z90aj8r"
+synopsis = "Generate in-source documentation"
+version = "1.0.3"
+
 [chalk]
-dependencies = ["srfi-1", "srfi-13", "getopt-long"]
+dependencies = []
 license = "bsd"
-sha256 = "1q3d0idqgdrfziwhwdjqx0aqbjhr2db5y4n6f4qc71irxlcsfy7v"
-synopsis = "Simple hahn-style in-source documentation"
-version = "0.3.5"
+sha256 = "0m2m0v6dhbpmizk1vsw9nrh0zqcn1pdppjsdrv96b4c5js280ncz"
+synopsis = "Syntax for in-source documentation"
+version = "1.0.2"
+
+[champ-tree]
+dependencies = ["datatype", "matchable", "yasos", "srfi-1", "srfi-69"]
+license = "gpl-3"
+sha256 = "1i2sw4f2a177d1in97ahm3cy43iz17i6a1jsmcqhh1yfdyvvh822"
+synopsis = "A persistent unordered dictionary data structure based on CHAMP tries."
+version = "0.2"
 
 [char-set-literals]
 dependencies = ["srfi-14"]
@@ -307,6 +342,13 @@ sha256 = "0a7jh9ihijh6b222v68kf01qav2vxb7zy7pqvbndvbbghw3q2cj5"
 synopsis = "Syntax and utility functions inspired by Clojure"
 version = "4"
 
+[cmark]
+dependencies = []
+license = "mit"
+sha256 = "0gqfrxfhqpkgw74n0nc9ckwz8wjymy8wrifxm028f53nv1rivh66"
+synopsis = "A chicken wrapper for cmark with markdown to sxml capabilities"
+version = "0.2.1"
+
 [coin-change]
 dependencies = []
 license = "unlicense"
@@ -377,12 +419,33 @@ sha256 = "1azz42wwnv404mry0hh7kyjbnaxy5l5f895yxrs4la8gmrgsa9d2"
 synopsis = "A featureful object system"
 version = "1.6"
 
+[crunch-simd]
+dependencies = ["srfi-1", "matchable", "crunch"]
+license = "bsd"
+sha256 = "1jvg233qc4zdpv8igrwfrifbm7nkrhbr4v0sidydy4qhp71jaija"
+synopsis = "SIMD extensions for the CRUNCH compiler"
+version = "0.2"
+
 [crunch]
 dependencies = ["srfi-1", "srfi-13", "matchable"]
 license = "bsd"
-sha256 = "06zh43ak51vfj4qj67f75gidsjsxr1c4j588p1q5hpikyr4lqbby"
+sha256 = "0ysmvy7dzykgjc1kjz3hmkbpick2f8w64znp1j5vb4b5ibaiw4m5"
 synopsis = "An embedded compiler for a statically typed subset of R7RS Scheme"
-version = "0.9991"
+version = "0.9996"
+
+[crypt]
+dependencies = ["compile-file"]
+license = "public-domain"
+sha256 = "0zlkjivm6l1jqf4kwmkpf5w3805xik9xabyih3hgh0w3giz0n14z"
+synopsis = "Secure password hashing through the Unix crypt() function"
+version = "1.1"
+
+[crypto-tools]
+dependencies = []
+license = "bsd"
+sha256 = "0igxb7brry7wm5klzwh22l8nnld8g72zd1r3zazgp0hqrdckkaqj"
+synopsis = "Useful cryptographic primitives"
+version = "1.5"
 
 [csm]
 dependencies = ["matchable", "srfi-1", "srfi-13", "srfi-14", "miscmacros"]
@@ -426,6 +489,13 @@ sha256 = "0sm5d7cbdgpb70qy7jc0yxri2wazcxj2q5ii6gcsbpkzjmfd2fka"
 synopsis = "A more convenient form of define-record"
 version = "2.1"
 
+[deterministic-threads]
+dependencies = []
+license = "bsd"
+sha256 = "0xvlzv7c6swphbsaqb1958jz3l1swa6wqn4i3f6yb184r57gimj9"
+synopsis = "disable timer-driven thread-scheduling globally"
+version = "0.1"
+
 [digraph]
 dependencies = ["vlist", "matchable", "yasos", "srfi-1"]
 license = "gpl-3"
@@ -489,6 +559,20 @@ sha256 = "09fvk82l23jdz50yjd9a70x4d9213rcvc5prdw6zs61vkj9axnsi"
 synopsis = "Creates tarballs for eggs in henrietta cache"
 version = "1.1.0"
 
+[endian-port]
+dependencies = ["iset", "byte-sequence", "endian-sequence"]
+license = "gpl-3"
+sha256 = "1wkd3lcv6yq7d72w0pr1pqy78xlkrnhb0fid0qkc7hxr6vry7z9b"
+synopsis = "An I/O port that supports different endian formats."
+version = "5.0"
+
+[endian-sequence]
+dependencies = ["byte-sequence"]
+license = "gpl-3"
+sha256 = "1185zica9s0d6pszjaafq28w3amlmcha5fwi020hf6syzd4fm77g"
+synopsis = "Endian-specific procedures for converting byte sequences to numeric values and vectors."
+version = "3.0"
+
 [ersatz]
 dependencies = ["datatype", "silex", "lalr", "utf8", "uri-generic", "srfi-1", "vector-lib"]
 license = "lgpl-3"
@@ -632,9 +716,9 @@ version = "2.3.0"
 [getopt-long]
 dependencies = ["srfi-1", "srfi-13", "srfi-14", "matchable"]
 license = "lgpl-3"
-sha256 = "054xnz9fsdk30plzw9rp944s03g2azrmnwcdji6d5wwx10v773hd"
+sha256 = "1pqzgppgzndzpxc6xl3jwyd2spbcz9ani6m55bpyg3bhibzlh6z9"
 synopsis = "Command line option parsing."
-version = "4.0"
+version = "4.1"
 
 [getopt-utils]
 dependencies = ["srfi-1", "getopt-long"]
@@ -695,9 +779,9 @@ version = "1.2.0"
 [henrietta-cache-git]
 dependencies = ["srfi-1"]
 license = "bsd"
-sha256 = "1f40bbsqjgaxsv3dpybvqwgplvy4aji86w8ddv6gk95v6vqhiwy1"
+sha256 = "1j99vhxq2ag3si6f61ffggi3s3vf9rgyhcga2i3gajlw65dyj3qs"
 synopsis = "A tool to convert and keep henrietta's cache in a git repository"
-version = "0.0.2"
+version = "0.0.3"
 
 [henrietta-cache]
 dependencies = ["http-client", "matchable", "srfi-1"]
@@ -721,11 +805,11 @@ synopsis = "HMAC provides a HMAC using the message-digest interface."
 version = "7.3.0"
 
 [html-parser]
-dependencies = ["srfi-13"]
+dependencies = []
 license = "bsd"
-sha256 = "1arabikig0g16izcnqpycdmcw5ffw12yfk4rkcgzfpzf4g25ppya"
+sha256 = "1pj3agv3w6gkj89v6gmiqj08wahpqd5wxsch6zn70385gibvnd0d"
 synopsis = "A permissive, scalable HTML parser."
-version = "0.4.1"
+version = "0.5.0"
 
 [http-client]
 dependencies = ["intarweb", "uri-common", "simple-md5", "sendfile", "srfi-1", "srfi-13", "srfi-18", "srfi-69"]
@@ -748,6 +832,13 @@ sha256 = "0ql50rymyzqaglv1q396shmlv1fi6qdgkbx0zdsjjj54j7ivw1ca"
 synopsis = "Chicken bindings to the ICU unicode library"
 version = "0.3.4"
 
+[imlib2]
+dependencies = ["foreigners"]
+license = "bsd"
+sha256 = "03521jiadn4x4g4w4xhs2w4yzw4vzv0l1ln4c0znx4x83nifpkfb"
+synopsis = "Chicken bindings for the Imlib2 image library"
+version = "1.2"
+
 [inotify]
 dependencies = ["miscmacros", "queues", "srfi-18", "srfi-69"]
 license = "mit"
@@ -888,6 +979,20 @@ sha256 = "05ghw01d2zbwcj3zpc1h9vw2dqrgjmjw175qwjlf5dfngkgq2ymh"
 synopsis = "list-utils"
 version = "3.4.0"
 
+[llama]
+dependencies = ["srfi-1", "srfi-69", "vector-lib", "blas", "random-mtzig", "endian-sequence", "endian-port", "getopt-long", "yasos", "datatype", "array-morphisms", "array-morphisms-crunch"]
+license = "mit"
+sha256 = "199armmmfzajlhjf8lbni2njf8f90gnx839h26p9kdka5zgnldz8"
+synopsis = "Inference with Llama2 model."
+version = "2.0"
+
+[lmdb-ht]
+dependencies = ["rabbit", "srfi-69", "srfi-13", "compile-file"]
+license = "bsd"
+sha256 = "1k7xj858lksijjbqsypfnzk3kbnlr9p9kawz51pfwzq6rl2mzcb4"
+synopsis = "Hashtable-like interface to the LMDB key-value database."
+version = "3.6"
+
 [locale]
 dependencies = ["srfi-1", "srfi-13", "check-errors", "regex"]
 license = "bsd"
@@ -895,6 +1000,13 @@ sha256 = "1x199lr186ybk628j8m6lfazs45s6nbwpag6b9w334pkmz3xkri9"
 synopsis = "Provides locale operations"
 version = "0.10.1"
 
+[logger]
+dependencies = ["srfi-1", "srfi-180"]
+license = "bsd-3-clause"
+sha256 = "17yzscxr8ihx7f03l1xpkr6kafmjcfbm32lfmy0d0v1z47qznhyr"
+synopsis = "Simple structured logging with per-module level control"
+version = "0.0.7"
+
 [lowdown]
 dependencies = ["char-set-literals", "clojurian", "comparse", "fancypants", "srfi-1", "srfi-13", "srfi-14", "srfi-69", "sxml-transforms"]
 license = "bsd"
@@ -965,6 +1077,13 @@ sha256 = "1kqanlldwvav2ql0phf9d1iawwmgd4kh12kdsmlqfzgimm0lccxk"
 synopsis = "Computes MD5 (RFC1321) checksums"
 version = "4.2.0"
 
+[medea]
+dependencies = ["comparse", "srfi-1", "srfi-13", "srfi-14", "srfi-69"]
+license = "bsd"
+sha256 = "05cfmlqnamhb78idxsvpnpyynfrn2g0l6mxhn0jxiaksx7k1ql0y"
+synopsis = "A JSON parser (and emitter) built with comparse"
+version = "5"
+
 [memcached]
 dependencies = ["base64", "srfi-13", "srfi-14"]
 license = "bsd"
@@ -996,9 +1115,9 @@ version = "4.4.0"
 [message-digest-type]
 dependencies = ["string-utils", "message-digest-primitive", "check-errors"]
 license = "bsd"
-sha256 = "1ajpxvq9wxjczlfj0658hrjk41cdjd0g769jxbzqmccqq84kasf2"
+sha256 = "1avbb6bw1xabppydd19ka41hnxhbl9aafqr9l08xc7a11jgbaiaf"
 synopsis = "Message Digest Type"
-version = "4.4.3"
+version = "4.4.4"
 
 [message-digest-utility]
 dependencies = ["srfi-1", "srfi-13", "message-digest", "xdg-basedir", "dynamic-import"]
@@ -1024,9 +1143,9 @@ version = "4.4.0"
 [micro-benchmark]
 dependencies = ["micro-stats"]
 license = "gplv3"
-sha256 = "13q0ia6fqny9c75i3smbzsc300iq1bkb64xrjxr7bi905vvikff7"
+sha256 = "1ysb1yga7c3afzdvx178f731bdvfsspdlvcrzhfa7ib2xszps0b1"
 synopsis = "Easily create micro-benchmarks"
-version = "0.3.5"
+version = "0.4.0"
 
 [micro-stats]
 dependencies = ["srfi-1", "sequences", "sequences-utils"]
@@ -1077,6 +1196,20 @@ sha256 = "1hxbxyq03ky2zfyjwawlb4x2v5mrlpdccxnm96c0cncb3v61bs63"
 synopsis = "MessagePack implementation for CHICKEN"
 version = "2.0.0"
 
+[nanograd-components]
+dependencies = ["srfi-1", "yasos", "blas", "nanograd", "array-morphisms"]
+license = "lgpl-3"
+sha256 = "1rgqpb94k625n7kpi7xvrjalg0fjfc7q9klx23x2naxh75jf8sdv"
+synopsis = "Model components for nanograd."
+version = "1.1"
+
+[nanograd]
+dependencies = ["test", "srfi-1", "srfi-69", "mathh", "vector-lib", "yasos", "blas", "cbor", "array-morphisms"]
+license = "lgpl-3"
+sha256 = "1k54zx7f09d2wxjw72jc8ck7cpcsk1qbkjv8whh3pjq2j82zc7ph"
+synopsis = "Minimalistic automatic differentiation framework."
+version = "3.2"
+
 [npdiff]
 dependencies = ["srfi-1", "srfi-4", "datatype", "yasos", "iset"]
 license = "gpl-3"
@@ -1101,9 +1234,9 @@ version = "0.1.1"
 [openssl]
 dependencies = ["srfi-1", "srfi-13", "srfi-18", "address-info"]
 license = "bsd"
-sha256 = "0asfiim7wypr6z9am856kwapqbgs503lyzl9ghs2lrfv9w2s2fd5"
+sha256 = "04vaxqr1wl2x62spfvpc2gm3f6adp1cxr6zg78b4xszwgrv9whcs"
 synopsis = "Bindings to the OpenSSL SSL/TLS library"
-version = "2.2.7"
+version = "2.2.8"
 
 [optimism]
 dependencies = []
@@ -1133,19 +1266,33 @@ sha256 = "1rs7irfgq7sfz3ng3m5qhsgh5fhkvwpdfihr65csyzk8pa6k0j31"
 synopsis = "Password-Based Key Derivation Function as defined in RFC2898"
 version = "1.4"
 
+[pdf-truetype]
+dependencies = ["pdf", "srfi-1", "srfi-13", "matchable"]
+license = "bsd"
+sha256 = "1x34jvpx9p1y23dac0ih5lfxf2pmxrdmjljwwf8h0a8sm5jc76mp"
+synopsis = "TrueType font embedding for the pdf egg."
+version = "1.0"
+
 [pdf]
-dependencies = ["srfi-1", "regex", "format"]
+dependencies = ["srfi-1", "srfi-13", "srfi-69", "format"]
 license = "bsd"
-sha256 = "1rr85jfvmw70rcln8hr2nhp4nll08jksg2b5zzp0shggk0y65x4r"
+sha256 = "15gachrrs020vdkrkc9yp1q28dg1j6cpaymqw0fnc3gl59zps3hg"
 synopsis = "A library for PDF generation."
-version = "2.1"
+version = "2.4"
+
+[pdfa]
+dependencies = ["pdf", "pdf-truetype", "srfi-1", "srfi-13", "srfi-69", "message-digest", "md5", "sxml-transforms", "datatype"]
+license = "bsd"
+sha256 = "10jffq71icrc5hxdxfl30lpzi1j36mhywf0ivbwynxak5vvf71bc"
+synopsis = "PDF/A-1b documents built on pdf: metadata, output intents and conformance checks."
+version = "1.0"
 
 [pebble]
-dependencies = ["lowdown", "sxml-transforms", "getopt-long", "srfi-18", "srfi-1", "r7rs"]
+dependencies = ["cmark", "html-parser", "getopt-long", "srfi-18", "srfi-1", "r7rs", "matchable", "svnwiki-sxml"]
 license = "agpl-3.0-only"
-sha256 = "1b5ql698fs73hcjgwjkkq1yzrlarn0zqakm67sq6fs55l93s85lx"
+sha256 = "0pk0dyysj9304l48if753ngzclgysny2gqjjzdilk0795zizv2zb"
 synopsis = "Simple static site generator"
-version = "0.1.5"
+version = "1.2.0"
 
 [posix-groups]
 dependencies = []
@@ -1266,12 +1413,19 @@ sha256 = "1n5x9fgkfw9yyyjxm75rl3d9v0w4sn3828b60av8xr6xmsm0cy02"
 synopsis = "MT19937 random number generator with Marsaglia and Tang's Ziggurat algorithm to generate random numbers from a non-uniform distribution."
 version = "5.2"
 
+[raylib]
+dependencies = []
+license = "mit"
+sha256 = "0dxmwp05x52af19932lqd183qffj4s5q24nf2yrw93ny59cmbvrp"
+synopsis = "Bindings for raylib: A simple and easy-to-use library to enjoy videogames programming"
+version = "2.0.0"
+
 [rb-tree]
 dependencies = ["datatype", "matchable", "yasos", "srfi-1"]
 license = "gpl-3"
-sha256 = "0mncq5rgzz47s9zj1f07yb9zscfdqzzq8k4zbijg1xgk2da5xhmm"
+sha256 = "0ha5g66326xhrmd819xrzy1b9y5gaq9692iywzh02p9avxpkgnzh"
 synopsis = "A sorted dictionary data structure based on red-black trees."
-version = "6.3"
+version = "6.5"
 
 [record-variants]
 dependencies = []
@@ -1301,6 +1455,13 @@ sha256 = "00r0j9dk0ldpjpskk8qm321g46rn0fn6q2i1in38iqn3502pvr1d"
 synopsis = "A Redis client library for Chicken Scheme"
 version = "0.9"
 
+[regex-case]
+dependencies = ["regex"]
+license = "bsd"
+sha256 = "1rxr1bp7jc87l1rbx8zhbvi948fpjjs5fzpyl0nyfia75d75lpg7"
+synopsis = "Provides an easy to use <code>case</code> construct for regular expression matching"
+version = "1.3"
+
 [regex]
 dependencies = []
 license = "bsd"
@@ -1329,6 +1490,20 @@ sha256 = "1hxfm0m7v9y5yvdwwc5d67h1g8h3miv99i9f0jr89i2rkj89xbcz"
 synopsis = "A RSS parser"
 version = "1.8"
 
+[s9fes-char-graphics-shapes]
+dependencies = ["srfi-1", "record-variants", "s9fes-char-graphics"]
+license = "public-domain"
+sha256 = "1242gycl7717q9qqlfgq60as489vpjjh5xggpzy0k0yl66n23z1j"
+synopsis = "Scheme 9 from Empty Space Char Graphics Shapes"
+version = "1.7.1"
+
+[s9fes-char-graphics]
+dependencies = ["srfi-1", "record-variants"]
+license = "public-domain"
+sha256 = "0sqjnxrjy8gp4w2x3fm8544767n194dyhbsadcqxhh9fzw7xsm9h"
+synopsis = "Scheme 9 from Empty Space Char Graphics"
+version = "1.22.0"
+
 [salmonella-diff]
 dependencies = ["salmonella", "salmonella-html-report", "srfi-1", "srfi-13", "sxml-transforms"]
 license = "bsd"
@@ -1374,9 +1549,9 @@ version = "3.0"
 [sequences-utils]
 dependencies = ["srfi-1", "srfi-69", "sequences"]
 license = "bsd"
-sha256 = "0zfwq3am0rb2cwdcvnz546mg7481zggjgzk0rh9ap40l4k5q9y9x"
+sha256 = "0b7bjzs55mirwhxy0h8132wn4cba371cn9vm3lbcyxfd7npjm05r"
 synopsis = "(More) Generic sequence operators"
-version = "0.6.0"
+version = "0.6.1"
 
 [sequences]
 dependencies = ["fast-generic", "srfi-42"]
@@ -1514,16 +1689,16 @@ version = "0.20"
 [spiffy-uri-match]
 dependencies = ["uri-match", "spiffy", "uri-common", "intarweb"]
 license = "bsd"
-sha256 = "00hbv8fjhz3pin37kax3fwwf8fm2y3bavy943b2ix66g5frjicb5"
+sha256 = "1jq0886dz2rjsvjk2ymm078fcx2igdyvyk2vs3z0lpfs8pi2ksz3"
 synopsis = "uri-match integration for spiffy"
-version = "1.0"
+version = "1.1"
 
 [spiffy]
 dependencies = ["intarweb", "uri-common", "uri-generic", "sendfile", "srfi-1", "srfi-13", "srfi-14", "srfi-18"]
 license = "bsd"
-sha256 = "1fxld47fc252i89r6gbf2asnv1x38d48sj501b8impr50yj2kbk6"
+sha256 = "118am9aivdyfmh6ps83wb2zadhfa4bkhrjri35qpi3c8l41sq80r"
 synopsis = "A small but powerful web server"
-version = "6.4"
+version = "6.5.2"
 
 [sql-null]
 dependencies = []
@@ -1532,6 +1707,13 @@ sha256 = "07pxp60i03mg647871x7fzj2qhvf3y922w2nn6s9286lmw1lqvkx"
 synopsis = "A convenience extension for representing SQL NULL values"
 version = "2.2"
 
+[sqlite3]
+dependencies = ["srfi-1", "srfi-13", "srfi-18", "srfi-69", "object-evict", "check-errors", "synch", "miscmacros", "matchable", "sql-null", "chicken-blob"]
+license = "bsd"
+sha256 = "0bcb66khhwcz3nrj5nv5mlfd967k5dl5cgyw5x6y4jwpphhwpsq5"
+synopsis = "Bindings to version 3.x of the SQLite API"
+version = "3.7.5"
+
 [srfi-1]
 dependencies = []
 license = "bsd"
@@ -1584,9 +1766,9 @@ version = "0.3.0"
 [srfi-127]
 dependencies = []
 license = "bsd"
-sha256 = "0v94zik8bpr0r0d7pz5g9ppp9h10b6q928ihy2hfab79g2w2accr"
+sha256 = "0z2yw5vzfap2sijldg9fsrwig5vxvnbi1sxn1cm3arq63fdw9f6h"
 synopsis = "SRFI-127: Lazy Sequences"
-version = "1.5.1"
+version = "1.6"
 
 [srfi-128]
 dependencies = ["r7rs"]
@@ -1633,9 +1815,9 @@ version = "0.3"
 [srfi-14]
 dependencies = ["srfi-1"]
 license = "bsd"
-sha256 = "03yajfyh1d58kk9hq5vhw69pf6x17wms7zpx8w7s59vzkn99l8a8"
+sha256 = "1c7z0673v5y0ca09h65sch2xpal5x2a4qr7hvwnhnway1ih5vxlz"
 synopsis = "SRFI-14 character-sets library"
-version = "0.2.3"
+version = "0.2.5"
 
 [srfi-141]
 dependencies = []
@@ -1658,6 +1840,20 @@ sha256 = "1da6yg2f4gxg70bdwc0xrz4z788kp3v5m5p16p2zciz5braxb87z"
 synopsis = "SRFI 144: Flonums"
 version = "0.1.4"
 
+[srfi-145]
+dependencies = []
+license = "mit"
+sha256 = "07plrgj3wz9a121a0hj2sk2xvzq6y0jzwr039076g7xwizlqdqas"
+synopsis = "SRFI 145: Assumptions"
+version = "0.1"
+
+[srfi-146]
+dependencies = ["hash-trie", "srfi-1", "srfi-128", "srfi-145", "srfi-158"]
+license = "mit"
+sha256 = "0y6m8ihbv5jl5z9n6h6g29g6h8263mqjq5xf1ydh5ripkica8dkh"
+synopsis = "SRFI 146: Mappings"
+version = "0.3"
+
 [srfi-151]
 dependencies = []
 license = "mit"
@@ -1668,9 +1864,9 @@ version = "1.0.3"
 [srfi-152]
 dependencies = ["srfi-13"]
 license = "mit"
-sha256 = "1i9jjcqaal3qchqyp9vlfhdw7fkcdn3a7s2cjqspcj6m00w23rwa"
+sha256 = "180ycfmvycxdlf68qpskkd25mkyqqf192rxbjapkl7bnv21znc4p"
 synopsis = "String library (reduced)"
-version = "1.0"
+version = "1.1"
 
 [srfi-158]
 dependencies = []
@@ -1710,9 +1906,9 @@ version = "0.3.1"
 [srfi-18]
 dependencies = []
 license = "bsd"
-sha256 = "1qrrcss2izy182akx1vpzv66r0mmrnk879kqlgd0hf5wsj1567j9"
+sha256 = "0k3w06wfiix15f6ag766jip7p1iam6g8nmmsfr7b16m41sadq4c8"
 synopsis = "SRFI-18 thread library"
-version = "0.2.2"
+version = "0.2.3"
 
 [srfi-180]
 dependencies = ["srfi-34", "srfi-35", "srfi-158"]
@@ -1735,6 +1931,13 @@ sha256 = "1021sgmy20y64mc72sms4fcd006936ivpc7xli9lwgzz2yflhnvl"
 synopsis = "Time Data Types and Procedures"
 version = "5.1.2"
 
+[srfi-194]
+dependencies = ["srfi-133", "srfi-27", "srfi-158"]
+license = "mit"
+sha256 = "0xigzmad8xxw4zs9cw9iri30w9ssrldm5wmjmd1b9ivaqwa1r131"
+synopsis = "Random data generators"
+version = "1.0.1"
+
 [srfi-196]
 dependencies = ["srfi-1", "srfi-13", "srfi-133", "typed-records"]
 license = "mit"
@@ -1777,6 +1980,13 @@ sha256 = "1hjj6ypgm1dpihqc7k1ajymm64xv70a4l0hg5p1yaw7nafifjgid"
 synopsis = "SRFI 233: INI files"
 version = "1.0.1"
 
+[srfi-252]
+dependencies = ["srfi-1", "srfi-64", "srfi-158", "srfi-194", "srfi-143", "srfi-144"]
+license = "mit"
+sha256 = "0izj6ngn3jrri9q1pdsla9qzj1x6ddhr5b44by1pghkm607fnxh1"
+synopsis = "Property Testing"
+version = "1.0.1"
+
 [srfi-253]
 dependencies = ["r7rs"]
 license = "mit"
@@ -1808,9 +2018,9 @@ version = "1.0.0"
 [srfi-278]
 dependencies = ["srfi-144"]
 license = "mit"
-sha256 = "0f74x20hddzaa43hxd74kbh8h3pxkx6n33bjxyzhn5xxrcjd8zs1"
+sha256 = "09kfhs5v4r1nwvj0ppdizmxdcwipgksp0kkm24x7wm705jwl9q1w"
 synopsis = "Supplemental Numerics (includes complex hyperbolic functions)"
-version = "0.2.1"
+version = "1.0.0"
 
 [srfi-29]
 dependencies = ["srfi-1", "srfi-13", "srfi-69", "locale", "posix-utils", "condition-utils", "check-errors"]
@@ -1892,9 +2102,9 @@ version = "1.0.7"
 [srfi-69-weak]
 dependencies = []
 license = "bsd"
-sha256 = "13zb2jbwk4g9dr6v0f46j7v60ns6kh9ggprbd32957x2ndpqzca9"
+sha256 = "009p80ij1vpqs711dh9c4v4s7iy7nc015hwa7c9am1kvvv1ip87x"
 synopsis = "SRFI-69/90 hash-table library (w/ weak references)"
-version = "2.3.3"
+version = "2.4.2"
 
 [srfi-69]
 dependencies = []
@@ -2081,9 +2291,9 @@ version = "4.2.0"
 [timed-resource]
 dependencies = ["srfi-1", "srfi-18", "record-variants", "miscmacros", "check-errors", "thread-utils", "synch"]
 license = "bsd"
-sha256 = "1ikwnwfjbwizlvydi48s0qqz175p7lnrwkbk8r69jw0aid9vil9q"
+sha256 = "0znyvjrby8plpa7ww1cnv7wxr4znmcbz33m2mg61bgd49bk3s5wp"
 synopsis = "Resource w/ Timeout"
-version = "2.4.4"
+version = "2.4.5"
 
 [tiny-prolog]
 dependencies = ["srfi-69"]
@@ -2176,6 +2386,13 @@ sha256 = "0rnhi5s01x36kx4jmmzmcb6j13h4pli9r5vn0yrhf8yrz2hi998j"
 synopsis = "Unicode support shim"
 version = "3.7.0"
 
+[uuid-lib]
+dependencies = ["record-variants"]
+license = "bsd"
+sha256 = "0q3pkz5zlq4934ynm83m3mr0rgmqa6vra6z6svhkcyk2jj40aw6n"
+synopsis = "OSF DCE 1.1 UUID"
+version = "0.0.18"
+
 [varg]
 dependencies = []
 license = "mit"
diff --git a/pkgs/development/compilers/chicken/6/overrides.nix b/pkgs/development/compilers/chicken/6/overrides.nix
index 16d64c96f318..6ab22acd0074 100644
--- a/pkgs/development/compilers/chicken/6/overrides.nix
+++ b/pkgs/development/compilers/chicken/6/overrides.nix
@@ -2,6 +2,7 @@
   stdenv,
   pkgs,
   lib,
+  chickenEggs,
 }:
 let
   inherit (lib) addMetaAttrs;
@@ -11,6 +12,9 @@ let
   addToBuildInputs = pkg: old: {
     buildInputs = (old.buildInputs or [ ]) ++ lib.toList pkg;
   };
+  addToPropagatedBuildInputs = pkg: old: {
+    propagatedBuildInputs = (old.propagatedBuildInputs or [ ]) ++ lib.toList pkg;
+  };
   addPkgConfig = old: {
     nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ pkgs.pkg-config ];
   };
@@ -46,9 +50,42 @@ in
     (addToBuildInputs (lib.optional stdenv.hostPlatform.isDarwin pkgs.libiconv) old)
     // lib.optionalAttrs stdenv.hostPlatform.isDarwin (addToCscOptions "-L -liconv" old);
   cairo = addToBuildInputsWithPkgConfig pkgs.cairo;
+  cmark = addToBuildInputs pkgs.cmark;
+  crypt =
+    old:
+    (addToBuildInputs pkgs.libxcrypt old)
+    # When cross-compiling, the build script cannot run its probe of which hash
+    # types crypt() supports, so they are forced to those libxcrypt is built
+    # with, which the probe would find. The DES ones have no scheme id, so the
+    # egg always provides those.
+    // lib.optionalAttrs (!lib.systems.equals stdenv.hostPlatform stdenv.buildPlatform) {
+      env =
+        let
+          hashTypes = {
+            "2a" = "blowfish";
+            "6" = "sha512";
+            "5" = "sha256";
+            "1" = "md5";
+          };
+        in
+        (old.env or { })
+        // {
+          FORCE_CRYPT_HASHTYPES = toString (
+            map (id: hashTypes.${id}) (lib.filter (id: hashTypes ? ${id}) pkgs.libxcrypt.enabledCryptSchemeIds)
+          );
+        };
+      # The build script also compiles the import library for the build
+      # platform, which the compiler for the target cannot do; the one for the
+      # target is built separately anyway.
+      postPatch = (old.postPatch or "") + ''
+        substituteInPlace build-crypt.scm \
+          --replace-fail '(compile-file "crypt.import.scm" #:options `("-s" "-O2"))' ""
+      '';
+    };
   espeak = addToBuildInputsWithPkgConfig pkgs.espeak-ng;
   ezxdisp = addToBuildInputsWithPkgConfig pkgs.libx11;
   icu = addToBuildInputsWithPkgConfig pkgs.icu;
+  imlib2 = addToBuildInputsWithPkgConfig pkgs.imlib2;
   lazy-ffi = addToBuildInputs pkgs.libffi;
   # The egg bundles the leptonica headers it needs, but not the library.
   leptonic = addToBuildInputs pkgs.leptonica;
@@ -67,6 +104,19 @@ in
     };
   openssl = addToBuildInputs pkgs.openssl;
   postgresql = addToBuildInputsWithPkgConfig pkgs.libpq;
+  raylib = addToBuildInputsWithPkgConfig pkgs.raylib;
+  sqlite3 = addToBuildInputs pkgs.sqlite;
+  uuid-lib = addToBuildInputs pkgs.libuuid;
+
+  # Missing dependencies in the upstream eggs.
+  # s9fes.draw-tree imports srfi-13.
+  s9fes-char-graphics = addToPropagatedBuildInputs chickenEggs.srfi-13;
+  # chicken.blob is no longer part of CHICKEN 6, but is provided by the
+  # chicken-blob egg.
+  aes = addToPropagatedBuildInputs chickenEggs.chicken-blob;
+  crypto-tools = addToPropagatedBuildInputs chickenEggs.chicken-blob;
+  lmdb-ht =
+    old: (addToBuildInputs pkgs.lmdb old) // (addToPropagatedBuildInputs chickenEggs.chicken-blob old);
 
   # fltk-config has to be on PATH: the egg runs it to get its compiler flags.
   # Those flags include -lGL and -lGLU, which fltk does not pull in itself.
@@ -116,10 +166,14 @@ in
   # ld: library not found for -lrt
   posix-shm = brokenOnDarwin;
 
-  # pdf-font.scm imports srfi-69, which is no longer a builtin unit in CHICKEN 6.
-  pdf = broken;
   # Unresolved identifiers: the egg is not CHICKEN 6 compatible.
   spiffy-uri-match = broken;
+  # chicken.compiler.support#read/source-info no longer exists.
+  begin-syntax = broken;
+  # chicken-home is no longer exported by chicken.platform.
+  chicken-doc = broken;
+  # "Cannot combine block compilation mode with emitting import libraries"
+  matchertext = broken;
 
   # feathers is implemented in Tcl and its .egg declares no source for the
   # program it builds, so chicken-install falls back to a feathers.scm that the
