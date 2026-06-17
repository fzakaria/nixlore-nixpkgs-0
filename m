From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: Handle dbus errors
Date: Wed, 17 Jun 2026 22:58:51 +0000
Message-ID: <528308.rc3431953386@nixpkgs.nixlore.dev>
In-Reply-To: <528308.patch.8afbdeeea838@nixpkgs.nixlore.dev>
References: <528308@nixpkgs.nixlore.dev> <528308.patch.8afbdeeea838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528308#discussion_r3431953386
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
> @@ -1594,9 +1600,12 @@ fn do_user_switch(parent_exe: String) -> anyhow::Result<()> {
> [...]
>                  while !*nixos_activation_done.borrow() {
> -                    _ = dbus_conn
> +                    let processed_message = dbus_conn
>                          .process(DBUS_PROCESS_TIME)
>                          .context("Failed to process dbus messages")?;
> +                    if !processed_message {
> +                        bail!("Timed out processing dbus messages");
> +                    }

```suggestion
                    _ = dbus_conn
                        .process(DBUS_PROCESS_TIME)
                        .context("Failed to process dbus messages")?;
```

Same issue here, this call was actually correct already, so drop this hunk.
