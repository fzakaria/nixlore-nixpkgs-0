From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib.cli.toCommandLine - handle format with space separator
Date: Mon, 22 Dec 2025 09:40:07 +0000
Message-ID: <473224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473224
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found in https://github.com/NixOS/nixpkgs/pull/471996, `lib.cli.toCommandLine` treats format with space separator as one argv, but most programs should treat it as two:

```
nix-repl> flagFormat = o: { option = "--${o}"; sep = " "; explicitBool = false; }

nix-repl> lib.cli.toCommandLine flagFormat { a = "1"; }
[ "--a 1" ]
```

I guess most programs should accept `[ "--a" "1" ]` rather than `[ "--a 1" ]`.

CC @Gabriella439 @Profpatsch @lukaswrz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/473224
