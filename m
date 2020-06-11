From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google Chrome complains that its SUID sandbox isn't configured correctly
Date: Thu, 11 Jun 2020 04:29:32 +0000
Message-ID: <89599.c642399141@nixpkgs.nixlore.dev>
In-Reply-To: <89599@nixpkgs.nixlore.dev>
References: <89599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89599#issuecomment-642399141
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos:
> Could you test if Google Chrome runs fine without `security.chromiumSuidSandbox.enable = true`?

If I remove that setting from my NixOS configuration and rebuild, then both Google Chrome and now Chromium crash on startup with an error message such as—

> `[31341:31341:0611/040512.056408:FATAL:setuid_sandbox_host.cc(158)] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I'm aborting now. You need to make sure that /nix/store/98a01h4pabdqsbf6ghny3chzgpp3z5h4-chromium-83.0.4103.97-sandbox/bin/__chromium-suid-sandbox is owned by root and has mode 4755.`

(The numbers at the beginning vary — I guess they're an address in memory or something?)

Let ***S*** abbreviate `security.chromiumSuidSandbox.enable = true`.  I observe that—
1. if I run a Chromium from a system generation without ***S*** in a system generation without ***S***, Chromium crashes as shown;
2. if I run a Chromium from a system generation with ***S*** in a system generation without ***S***, Chromium crashes as shown;
3. if I run a Chromium from a system generation without ***S*** in a system generation with ***S***, Chromium works; and
4. if I run a Chromium from a system generation with ***S*** in a system generation with ***S***, Chromium works.

In cases (3) and (4), &lt;chrome://sandbox&gt; says "You are adequately sandboxed." (Edit: It also lists the "Layer 1 Sandbox" as "SUID".)

Edit: I note that I do have `security.allowUserNamespaces = true`.
