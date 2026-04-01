From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nim_lk: SIGSEGV: Illegal storage access on darwin using nim 2.2.8.
Date: Wed, 01 Apr 2026 14:52:52 +0000
Message-ID: <505700.c4170665272@nixpkgs.nixlore.dev>
In-Reply-To: <505700@nixpkgs.nixlore.dev>
References: <505700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505700#issuecomment-4170665272
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have ran the commands above:
1. 
```
❯ nix run "github:nixos/nixpkgs/master#nim_lk" $(nix build "github:nixos/nixpkgs/master#nph.src" --print-out-paths)
warning: ignoring the client-specified setting 'auto-optimise-store', because it is a restricted setting and you are not a trusted user
warning: ignoring the client-specified setting 'auto-optimise-store', because it is a restricted setting and you are not a trusted user
warning: ignoring the client-specified setting 'auto-optimise-store', because it is a restricted setting and you are not a trusted user
warning: ignoring the client-specified setting 'auto-optimise-store', because it is a restricted setting and you are not a trusted user
SIGSEGV: Illegal storage access. (Attempt to read from nil?)
[1]    9811 segmentation fault  nix run "github:nixos/nixpkgs/master#nim_lk"
```
2. 
```
❯ nix-shell \
  --expr 'with import (fetchTarball "https://github.com/nixos/nixpkgs/archive/master.tar.gz") {}; mkShell { buildInputs = [ nim openssl ]; }' \
  --pure \
  --command 'nim r -d:ssl --eval:"import std/httpclient;assert newHttpClient().getContent(\"https://google.com\").len > 0"'
unpacking 'https://github.com/nixos/nixpkgs/archive/master.tar.gz' into the Git cache...
warning: ignoring the client-specified setting 'auto-optimise-store', because it is a restricted setting and you are not a trusted user
this path will be fetched (0.01 MiB download, 0.03 MiB unpacked):
  /nix/store/qkqlwh8m8d6ljc4ax801vvpv4ysq8rnn-arm64-apple-darwin-nim-wrapper-2.2.4
copying path '/nix/store/qkqlwh8m8d6ljc4ax801vvpv4ysq8rnn-arm64-apple-darwin-nim-wrapper-2.2.4' from 'https://cache.nixos.org'...
Hint: used config file '/nix/store/iqr7isd25fkjmy827p8gq4mjlpbyzf0p-nim-unwrapped-2.2.4/nim/config/nim.cfg' [Conf]
Hint: used config file '/nix/store/iqr7isd25fkjmy827p8gq4mjlpbyzf0p-nim-unwrapped-2.2.4/nim/config/config.nims' [Conf]
.........................................................................................................................................................
CC: @m..@s..@s..@s..@s..@snix@sstore@siqr7isd25fkjmy827p8gq4mjlpbyzf0p-nim-unwrapped-2.2.4@snim@slib@ssystem@sexceptions.nim
CC: @m..@s..@s..@s..@s..@snix@sstore@siqr7isd25fkjmy827p8gq4mjlpbyzf0p-nim-unwrapped-2.2.4@snim@slib@sstd@sprivate@sdigitsutils.nim
CC: @m..@s..@s..@s..@s..@snix@sstore@siqr7isd25fkjmy827p8gq4mjlpbyzf0p-nim-unwrapped-2.2.4@snim@slib@sstd@sassertions.nim
CC: @m..@s..@s..@s..@s..@snix@sstore@siqr7isd25fkjmy827p8gq4mjlpbyzf0p-nim-unwrapped-2.2.4@snim@slib@ssystem@sdollars.nim
CC: @m..@s..@s..@s..@s..@snix@sstore@siqr7isd25fkjmy827p8gq4mjlpbyzf0p-nim-unwrapped-2.2.4@snim@slib@sstd@ssyncio.nim
CC: @m..@s..@s..@s..@s..@snix@sstore@siqr7isd25fkjmy827p8gq4mjlpbyzf0p-nim-unwrapped-2.2.4@snim@slib@ssystem.nim
CC: @m..@s..@s..@s..@s..@snix@sstore@siqr7isd25fkjmy827p8gq4mjlpbyzf0p-nim-unwrapped-2.2.4@snim@slib@spure@sparseutils.nim
CC: @m..@s..@s..@s..@s..@snix@sstore@siqr7isd25fkjmy827p8gq4mjlpbyzf0p-nim-unwrapped-2.2.4@snim@slib@spure@smath.nim
CC: @m..@s..@s..@s..@s..@snix@sstore@siqr7isd25fkjmy827p8gq4mjlpbyzf0p-nim-unwrapped-2.2.4@snim@slib@spure@salgorithm.nim
CC: @m..@s..@s..@s..@s..@snix@sstore@siqr7isd25fkjmy827p8gq4mjlpbyzf0p-nim-unwrapped-2.2.4@snim@slib@spure@sstrutils.nim
CC: @m..@s..@s..@s..@s..@snix@sstore@siqr7isd25fkjmy827p8gq4mjlpbyzf0p-nim-unwrapped-2.2.4@snim@slib@spure@spathnorm.nim
CC: @m..@s..@s..@s..@s..@snix@sstore@siqr7isd25fkjmy827p8gq4mjlpbyzf0p-nim-unwrapped-2.2.4@snim@slib@sstd@soserrors.nim
CC: @m..@s..@s..@s..@s..@snix@sstore@siqr7isd25fkjmy827p8gq4mjlpbyzf0p-nim-unwrapped-2.2.4@snim@slib@sposix@sposix.nim
CC: @m..@s..@s..@s..@s..@snix@sstore@siqr7isd25fkjmy827p8gq4mjlpbyzf0p-nim-unwrapped-2.2.4@snim@slib@sstd@sprivate@soscommon.nim
CC: @m..@s..@s..@s..@s..@snix@sstore@siqr7isd25fkjmy827p8gq4mjlpbyzf0p-nim-unwrapped-2.2.4@snim@slib@sstd@sprivate@sospaths2.nim
CC: @m..@s..@s..@s..@s..@snix@sstore@siqr7isd25fkjmy827p8gq4mjlpbyzf0p-nim-unwrapped-2.2.4@snim@slib@spure@stimes.nim
CC: @m..@s..@s..@s..@s..@snix@sstore@siqr7isd25fkjmy827p8gq4mjlpbyzf0p-nim-unwrapped-2.2.4@snim@slib@sstd@senvvars.nim
CC: @m..@s..@s..@s..@s..@snix@sstore@siqr7isd25fkjmy827p8gq4mjlpbyzf0p-nim-unwrapped-2.2.4@snim@slib@sstd@scmdline.nim
CC: @m..@s..@s..@s..@s..@snix@sstore@siqr7isd25fkjmy827p8gq4mjlpbyzf0p-nim-unwrapped-2.2.4@snim@slib@spure@sos.nim
CC: @m..@s..@s..@s..@s..@snix@sstore@siqr7isd25fkjmy827p8gq4mjlpbyzf0p-nim-unwrapped-2.2.4@snim@slib@spure@snativesockets.nim
CC: @m..@s..@s..@s..@s..@snix@sstore@siqr7isd25fkjmy827p8gq4mjlpbyzf0p-nim-unwrapped-2.2.4@snim@slib@spure@shashes.nim
CC: @m..@s..@s..@s..@s..@snix@sstore@siqr7isd25fkjmy827p8gq4mjlpbyzf0p-nim-unwrapped-2.2.4@snim@slib@spure@scollections@ssets.nim
CC: @m..@s..@s..@s..@s..@snix@sstore@siqr7isd25fkjmy827p8gq4mjlpbyzf0p-nim-unwrapped-2.2.4@snim@slib@sstd@smonotimes.nim
CC: @m..@s..@s..@s..@s..@snix@sstore@siqr7isd25fkjmy827p8gq4mjlpbyzf0p-nim-unwrapped-2.2.4@snim@slib@spure@sdynlib.nim
CC: @m..@s..@s..@s..@s..@snix@sstore@siqr7isd25fkjmy827p8gq4mjlpbyzf0p-nim-unwrapped-2.2.4@snim@slib@swrappers@sopenssl.nim
CC: @m..@s..@s..@s..@s..@snix@sstore@siqr7isd25fkjmy827p8gq4mjlpbyzf0p-nim-unwrapped-2.2.4@snim@slib@spure@sssl_certs.nim
CC: @m..@s..@s..@s..@s..@snix@sstore@siqr7isd25fkjmy827p8gq4mjlpbyzf0p-nim-unwrapped-2.2.4@snim@slib@spure@snet.nim
CC: @m..@s..@s..@s..@s..@snix@sstore@siqr7isd25fkjmy827p8gq4mjlpbyzf0p-nim-unwrapped-2.2.4@snim@slib@spure@sbase64.nim
CC: @m..@s..@s..@s..@s..@snix@sstore@siqr7isd25fkjmy827p8gq4mjlpbyzf0p-nim-unwrapped-2.2.4@snim@slib@spure@suri.nim
CC: @m..@s..@s..@s..@s..@snix@sstore@siqr7isd25fkjmy827p8gq4mjlpbyzf0p-nim-unwrapped-2.2.4@snim@slib@spure@scollections@stables.nim
CC: @m..@s..@s..@s..@s..@snix@sstore@siqr7isd25fkjmy827p8gq4mjlpbyzf0p-nim-unwrapped-2.2.4@snim@slib@spure@srandom.nim
CC: @m..@s..@s..@s..@s..@snix@sstore@siqr7isd25fkjmy827p8gq4mjlpbyzf0p-nim-unwrapped-2.2.4@snim@slib@spure@shttpcore.nim
CC: @m..@s..@s..@s..@s..@snix@sstore@siqr7isd25fkjmy827p8gq4mjlpbyzf0p-nim-unwrapped-2.2.4@snim@slib@spure@sstreams.nim
CC: @m..@s..@s..@s..@s..@snix@sstore@siqr7isd25fkjmy827p8gq4mjlpbyzf0p-nim-unwrapped-2.2.4@snim@slib@spure@sasyncfutures.nim
CC: @m..@s..@s..@s..@s..@snix@sstore@siqr7isd25fkjmy827p8gq4mjlpbyzf0p-nim-unwrapped-2.2.4@snim@slib@spure@sasyncdispatch.nim
CC: @m..@s..@s..@s..@s..@snix@sstore@siqr7isd25fkjmy827p8gq4mjlpbyzf0p-nim-unwrapped-2.2.4@snim@slib@spure@shttpclient.nim
CC: @mcmdfile.nim
Hint:  [Link]
Hint: mm: orc; threads: on; opt: none (DEBUG BUILD, `-d:release` generates faster code)
76587 lines; 1.859s; 141.227MiB peakmem; proj: cmdfile; out: /Users/eveeifyeve/.cache/nim/cmdfile_d/cmdfile_69BAE0DB483C59BBAD06E9A26740BB6FC7F9E81A [SuccessX]
Hint: /Users/eveeifyeve/.cache/nim/cmdfile_d/cmdfile_69BAE0DB483C59BBAD06E9A26740BB6FC7F9E81A [Exec]
```
3. 
```
❯ nix-shell \
  --expr 'with import (fetchTarball "https://github.com/Eveeifyeve/nixpkgs/archive/nim-refractor-1.tar.gz") {}; mkShell { buildInputs = [ nim openssl ]; }' \
  --pure \
  --command 'nim r -d:ssl --eval:"import std/httpclient;assert newHttpClient().getContent(\"https://google.com\").len > 0"'

unpacking 'https://github.com/Eveeifyeve/nixpkgs/archive/nim-refractor-1.tar.gz' into the Git cache...
warning: ignoring the client-specified setting 'auto-optimise-store', because it is a restricted setting and you are not a trusted user
Hint: used config file '/nix/store/scsv40cmmnl6fz66972naxwsgzy7h70l-nim-unwrapped-2.2.8/nim/config/nim.cfg' [Conf]
Hint: used config file '/nix/store/scsv40cmmnl6fz66972naxwsgzy7h70l-nim-unwrapped-2.2.8/nim/config/config.nims' [Conf]
...........................................................................................................................................................
CC: system/exceptions.nim
CC: std/private/digitsutils.nim
CC: std/assertions.nim
CC: system/dollars.nim
CC: std/syncio.nim
CC: system.nim
CC: parseutils.nim
CC: math.nim
CC: algorithm.nim
CC: strutils.nim
CC: pathnorm.nim
CC: std/oserrors.nim
CC: posix.nim
CC: std/private/oscommon.nim
CC: std/private/ospaths2.nim
CC: times.nim
CC: std/envvars.nim
CC: std/cmdline.nim
CC: os.nim
CC: nativesockets.nim
CC: hashes.nim
CC: sets.nim
CC: std/monotimes.nim
CC: dynlib.nim
CC: openssl.nim
CC: ssl_certs.nim
CC: net.nim
CC: base64.nim
CC: uri.nim
CC: tables.nim
CC: random.nim
CC: httpcore.nim
CC: streams.nim
CC: asyncfutures.nim
CC: asyncdispatch.nim
CC: httpclient.nim
CC: cmdfile.nim
Hint:  [Link]
Hint: mm: orc; threads: on; opt: none (DEBUG BUILD, `-d:release` generates faster code)
77346 lines; 1.682s; 139.777MiB peakmem; proj: cmdfile; out: /Users/eveeifyeve/.cache/nim/cmdfile_d/cmdfile_027C264BF0FB561D22A764CE0977C933501590A7 [SuccessX]
Hint: /Users/eveeifyeve/.cache/nim/cmdfile_d/cmdfile_027C264BF0FB561D22A764CE0977C933501590A7 [Exec]
```
