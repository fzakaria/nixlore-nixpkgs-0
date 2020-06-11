From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google Chrome complains that its SUID sandbox isn't configured correctly
Date: Thu, 11 Jun 2020 09:29:42 +0000
Message-ID: <89599.c642530554@nixpkgs.nixlore.dev>
In-Reply-To: <89599@nixpkgs.nixlore.dev>
References: <89599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89599#issuecomment-642530554
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: I note that I do have `security.allowUserNamespaces = true`.

Huh, that's strange... I suspected this would be the problem due to the hardened kernel patches but with user namespaces the sandboxing should work. Does e.g. `unshare --user --pid echo Success` also work?

> [31341:31341:0611/040512.056408:FATAL:setuid_sandbox_host.cc(158)] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I'm aborting now. You need to make sure that /nix/store/98a01h4pabdqsbf6ghny3chzgpp3z5h4-chromium-83.0.4103.97-sandbox/bin/__chromium-suid-sandbox is owned by root and has mode 4755.

On my system I don't get any messages about the SUID sandbox with Chromium, I assume this is because the user namespaces sandbox work and the SUID sandbox is only used as a fallback (but this behaviour could also be different with Google Chrome).

I guess you basically have two options:
1) Try to get the user namespaces sandbox of Google Chrome to work
2) Patch Google Chrome to use the correct SUID binary (the one from Chromium should be in `/run/wrappers/bin/` but I don't know if it'll work for Chrome as well or if we need another NixOS module and SUID binary for that)
