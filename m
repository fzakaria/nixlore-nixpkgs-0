From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencc: 1.3.0 -> 1.4.1
Date: Mon, 17 Aug 2026 22:04:58 +0000
Message-ID: <553503.c5320801390@nixpkgs.nixlore.dev>
In-Reply-To: <553503@nixpkgs.nixlore.dev>
References: <553503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553503#issuecomment-5320801390
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It breaks `ibus-engines.libpinyin`, probably because it is built with C++ standard less than 17?
Will have to look into this

```
In file included from /nix/store/gy4jn28shygkmfsw598rnj2c13wypwjb-opencc-1.4.1/include/opencc/SimpleConverter.hpp:29,
                 from /nix/store/gy4jn28shygkmfsw598rnj2c13wypwjb-opencc-1.4.1/include/opencc/opencc.h:25,
                 from PYSimpTradConverter.cc:28:
/nix/store/gy4jn28shygkmfsw598rnj2c13wypwjb-opencc-1.4.1/include/opencc/ResourceProvider.hpp:52:36: error: 'std::string_view' has not been declared
   52 |   virtual std::string Resolve(std::string_view resourceName) const = 0;
      |                                    ^~~~~~~~~~~
/nix/store/gy4jn28shygkmfsw598rnj2c13wypwjb-opencc-1.4.1/include/opencc/ResourceProvider.hpp:52:36: note: 'std::string_view' is only available from C++17 onwards
/nix/store/gy4jn28shygkmfsw598rnj2c13wypwjb-opencc-1.4.1/include/opencc/ResourceProvider.hpp:55:20: error: 'std::string_view' has not been declared
   55 |   GetResource(std::string_view resourceName) const;
      |                    ^~~~~~~~~~~
/nix/store/gy4jn28shygkmfsw598rnj2c13wypwjb-opencc-1.4.1/include/opencc/ResourceProvider.hpp:55:20: note: 'std::string_view' is only available from C++17 onwards
/nix/store/gy4jn28shygkmfsw598rnj2c13wypwjb-opencc-1.4.1/include/opencc/ResourceProvider.hpp:62:28: error: 'std::string_view' has not been declared
   62 |   std::string Resolve(std::string_view resourceName) const override;
      |                            ^~~~~~~~~~~
/nix/store/gy4jn28shygkmfsw598rnj2c13wypwjb-opencc-1.4.1/include/opencc/ResourceProvider.hpp:62:28: note: 'std::string_view' is only available from C++17 onwards
/nix/store/gy4jn28shygkmfsw598rnj2c13wypwjb-opencc-1.4.1/include/opencc/ResourceProvider.hpp:76:28: error: 'std::string_view' has not been declared
   76 |   std::string Resolve(std::string_view resourceName) const override;
      |                            ^~~~~~~~~~~
/nix/store/gy4jn28shygkmfsw598rnj2c13wypwjb-opencc-1.4.1/include/opencc/ResourceProvider.hpp:76:28: note: 'std::string_view' is only available from C++17 onwards
/nix/store/gy4jn28shygkmfsw598rnj2c13wypwjb-opencc-1.4.1/include/opencc/ResourceProvider.hpp:79:20: error: 'std::string_view' has not been declared
   79 |   GetResource(std::string_view resourceName) const override;
      |                    ^~~~~~~~~~~
/nix/store/gy4jn28shygkmfsw598rnj2c13wypwjb-opencc-1.4.1/include/opencc/ResourceProvider.hpp:79:20: note: 'std::string_view' is only available from C++17 onwards
/nix/store/gy4jn28shygkmfsw598rnj2c13wypwjb-opencc-1.4.1/include/opencc/SimpleConverter.hpp:135:28: error: 'std::string_view' has not been declared
  135 |   std::string Convert(std::string_view input) const;
      |                            ^~~~~~~~~~~
/nix/store/gy4jn28shygkmfsw598rnj2c13wypwjb-opencc-1.4.1/include/opencc/SimpleConverter.hpp:135:28: note: 'std::string_view' is only available from C++17 onwards
/nix/store/gy4jn28shygkmfsw598rnj2c13wypwjb-opencc-1.4.1/include/opencc/SimpleConverter.hpp:177:43: error: 'std::string_view' has not been declared
  177 |   ConversionInspectionResult Inspect(std::string_view input) const;
      |                                           ^~~~~~~~~~~
```
