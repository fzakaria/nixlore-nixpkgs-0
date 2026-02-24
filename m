From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: conan (patch-ng dependency)
Date: Tue, 24 Feb 2026 23:15:32 +0000
Message-ID: <493600.c3955261646@nixpkgs.nixlore.dev>
In-Reply-To: <493600@nixpkgs.nixlore.dev>
References: <493600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493600#issuecomment-3955261646
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can be used
```
final: prev:

let
  pythonForConan = prev.python3.override {
    packageOverrides = pyFinal: pyPrev: {
      patch-ng = pyPrev.patch-ng.overridePythonAttrs (_: {
        version = "1.18.1";
        src = prev.fetchPypi {
          pname = "patch-ng";
          version = "1.18.1";
          hash = "sha256-Uv1G7kb2yGZ2kmgsH9cTTtxlotLQhOvsHSlaYIf8ApE=";
        };
      });
    };
  };
in
{
  conan = prev.conan.override {
    python3Packages = pythonForConan.pkgs;
  };
}
```
