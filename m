From: "sudoer777" <sudoer777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: killed due to invalid signature (aarch64-darwin, macOS 27 Beta 4)
Date: Mon, 10 Aug 2026 15:44:43 +0000
Message-ID: <550300.c5242548455@nixpkgs.nixlore.dev>
In-Reply-To: <550300@nixpkgs.nixlore.dev>
References: <550300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550300#issuecomment-5242548455
X-GitHub-Login: sudoer777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@delafthi Change the codesign line to:

```diff
- codesign --force --sign - $out/bin/opencode
+ codesign --force --sign - $out/bin/.opencode-wrapped
```

Then it works.
