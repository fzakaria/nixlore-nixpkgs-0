From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.docling-parse: mark as broken
Date: Tue, 21 Oct 2025 00:17:42 +0000
Message-ID: <453902.rc2446428007@nixpkgs.nixlore.dev>
In-Reply-To: <453902.rc2446199215@nixpkgs.nixlore.dev>
References: <453902@nixpkgs.nixlore.dev> <453902.rc2446199215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453902#discussion_r2446428007
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/docling-parse/default.nix b/pkgs/development/python-modules/docling-parse/default.nix
> @@ -102,5 +102,8 @@ buildPythonPackage rec {
>      homepage = "https://github.com/DS4SD/docling-parse";
>      license = lib.licenses.mit;
>      maintainers = [ ];
> +    # error: no matching conversion for functional-style cast from 'bool' to 'nlohmann::basic_json<>'
> +    # See https://github.com/docling-project/docling-parse/issues/172 for context

Well, nuts. If you patch nlohmann_json, you get another build error:
```sh
In file included from /build/source/src/v2.h:41,
                 from /build/source/app/parse_v2_fonts.cpp:17:
/build/source/src/v2/qpdf/to_json.h: In function ‘nlohmann::json_abi_v3_12_0::json pdflib::to_json(QPDFObjectHandle, std::set<std::__cxx11::basic_string<char> >, int, int)’:
/build/source/src/v2/qpdf/to_json.h:165:22: error: no match for ‘operator=’ (ope:
```
