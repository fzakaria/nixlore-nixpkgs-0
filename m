From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtquickeffectmaker.: Does not find default nodes
Date: Wed, 06 Aug 2025 20:20:11 +0000
Message-ID: <430844.c3161480542@nixpkgs.nixlore.dev>
In-Reply-To: <430844@nixpkgs.nixlore.dev>
References: <430844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430844#issuecomment-3161480542
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This solves it:
```nix
        postPatch= ''
          substituteInPlace ./tools/qqem/applicationsettings.cpp \
         --replace "QLibraryInfo::path(QLibraryInfo::QmlImportsPath)"  "QStringLiteral(\"$out/lib/qt-6/qml\")"
";
```
But seems ugly to me, I guess there is some prefix that needs to replaced by $out, but I'm not sure which one and if it should be done in all the other qt dev tools.
