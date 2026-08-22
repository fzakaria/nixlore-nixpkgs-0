From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkosi: "mkosi vm" fails because mkosi-sandbox wrapper breaks sandbox.main() __name__ guard
Date: Sat, 22 Aug 2026 01:17:54 +0000
Message-ID: <510068.c5377007385@nixpkgs.nixlore.dev>
In-Reply-To: <510068@nixpkgs.nixlore.dev>
References: <510068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510068#issuecomment-5377007385
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I worked around this by removing the Python wrapper file, instead just replacing the shebang:

```nix
postFixup = ''
  rm -f "$out/bin/mkosi-sandbox" "$out/bin/.mkosi-sandbox-wrapped"
  cp "$out/${python3Packages.python.sitePackages}/mkosi/sandbox.py" "$out/bin/mkosi-sandbox"
  sed -i "1i#!${python3Packages.python.interpreter} -SI" "$out/bin/mkosi-sandbox"
  chmod +x "$out/bin/mkosi-sandbox"
'';
```
