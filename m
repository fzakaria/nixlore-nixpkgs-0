From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: fix tailscale up when using extraSetFlags
Date: Sat, 15 Nov 2025 00:59:44 +0000
Message-ID: <461429.c3535235260@nixpkgs.nixlore.dev>
In-Reply-To: <461429@nixpkgs.nixlore.dev>
References: <461429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461429#issuecomment-3535235260
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What might work is something like:

```diff
               case "$state" in
                 NeedsLogin)
                   echo "Server needs authentication, sending auth key"
-                  tailscale up --auth-key "$(cat ${cfg.authKeyFile})${params}" ${escapeShellArgs cfg.extraUpFlags}
+                  tailscale up --auth-key "$(cat ${cfg.authKeyFile})${params}"
                   ;;
                 Running)
+                  tailscale up --reset ${escapeShellArgs cfg.extraUpFlags}
                   echo "Tailscale is running"
                   systemd-notify --ready
                   exit 0
```

I don't like that the `Running` case is modifying the state and may fail before telling systemd that it's ready.

But the idea is to pass `--reset`, which would allow changing the flags in an idempotent way.

Anyway, this would require a lot of testing, on a different PR.
