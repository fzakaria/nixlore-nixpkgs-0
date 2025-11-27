From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_25.11_=E2=80=93_Release_schedule?=
Date: Thu, 27 Nov 2025 04:51:31 +0000
Message-ID: <443568.c3584196225@nixpkgs.nixlore.dev>
In-Reply-To: <443568@nixpkgs.nixlore.dev>
References: <443568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443568#issuecomment-3584196225
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python environments are still broken on darwin. Caused by #451871

Fixed by #462090, when it merges into master.
```
~/Git/nixpkgs release-25.11*
❯ git rev-parse HEAD
d4ab9e921067f0953e9107d31ad589f2ae2d16ec

~/Git/nixpkgs release-25.11*
❯ nix shell --impure --expr 'with import ./. {}; python3.withPackages (p: [ p.requests ])' --command python3 -c "import requests"
Traceback (most recent call last):
  File "<string>", line 1, in <module>
    import requests
ModuleNotFoundError: No module named 'requests'
```
