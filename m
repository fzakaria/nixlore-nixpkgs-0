From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: Handle dbus errors
Date: Wed, 17 Jun 2026 22:56:54 +0000
Message-ID: <528308.rc3431947033@nixpkgs.nixlore.dev>
In-Reply-To: <528308.patch.8afbdeeea838@nixpkgs.nixlore.dev>
References: <528308@nixpkgs.nixlore.dev> <528308.patch.8afbdeeea838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528308#discussion_r3431947033
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
> @@ -1073,14 +1073,20 @@ fn login1_proxy(conn: &LocalConnection) -> Proxy<'_, &LocalConnection> {
> [...]
>          );
> -        _ = conn.process(DBUS_PROCESS_TIME);
> +        let processed_message = conn
> +            .process(DBUS_PROCESS_TIME)
> +            .context("Failed to process dbus messages while waiting for jobs")?;
> +        if !processed_message {
> +            bail!("Timed out processing dbus messages while waiting for jobs");
> +        }

```suggestion
        _ = conn
            .process(DBUS_PROCESS_TIME)
            .context("Failed to process dbus messages while waiting for jobs")?;
```

This is not correct, a return value of `false` here simply means that no message was received in the `DBUS_PROCESS_TIME` timeout, but the request is still being processed, so we definitely want to retry and wait longer in that case.
The actual bugfix is just the `?` that you added on the `process()` call.

So we should keep the `context()?`, but drop the if statement and explicit `bail!()`.

This also matches other places in this file where we do this correctly already, AFAICT this is the only location that was missed.
