From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-oomd: add `After=swap.target` to fix swap detection issues
Date: Sun, 31 Aug 2025 20:16:34 +0000
Message-ID: <438995.c3240385781@nixpkgs.nixlore.dev>
In-Reply-To: <438995@nixpkgs.nixlore.dev>
References: <438995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438995#issuecomment-3240385781
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could probably add a comment to each specific entry in that `.after = [ ... ]` to let future contributors know when it should be dropped. Might help with knowing when to drop the property whenever `systemd` gets bumped.

```diff
-    # TODO: Added upstream in upcoming systemd release. Good to drop once we use v258 or later
    systemd.services.systemd-oomd.after = [
-      "swap.target"
+      "swap.target" # TODO: drop after systemd v258
-      "systemd-sysusers.service"
+      "systemd-sysusers.service" # TODO: drop after systemd v257.8
    ];
```
