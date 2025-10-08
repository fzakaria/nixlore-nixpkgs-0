From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.docling-core: 2.48.2 -> 2.48.4
Date: Wed, 08 Oct 2025 12:56:50 +0000
Message-ID: <449821.c3381386799@nixpkgs.nixlore.dev>
In-Reply-To: <449821@nixpkgs.nixlore.dev>
References: <449821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449821#issuecomment-3381386799
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All failures are caused by `python3Packages.docling-parse` failing with:
```
/nix/var/nix/builds/nix-32073-3191813999/source/src/v2/qpdf/to_json.h:165:20: error: no viable overloaded '='
  165 |             result = val;
      |             ~~~~~~ ^ ~~~
```
and
```
/nix/var/nix/builds/nix-32073-3191813999/source/src/v2/pdf_resources/page_cell.h:188:12: error: no matching member function for call to 'push_back'
  188 |       cell.push_back(widget); // 19
      |       ~~~~~^~~~~~~~~
```
and
```
/nix/store/5ibw2ya5h690yv3qs378x97q3ri7zjgg-nlohmann_json-3.12.0/include/nlohmann/detail/input/json_sax.hpp:425:20: error: no matching conversion for functional-style cast from 'bool' to 'nlohmann::basic_json<>'
  425 |             root = BasicJsonType(std::forward<Value>(v));
      |                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```
