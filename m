From: "Thomasdezeeuw" <Thomasdezeeuw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: Handle dbus errors
Date: Thu, 18 Jun 2026 10:54:24 +0000
Message-ID: <528308.rc3435214370@nixpkgs.nixlore.dev>
In-Reply-To: <528308.rc3431947033@nixpkgs.nixlore.dev>
References: <528308@nixpkgs.nixlore.dev> <528308.rc3431947033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528308#discussion_r3435214370
X-GitHub-Login: Thomasdezeeuw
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

That would mean that this code can still loop forever if no messages are received. Without this change `DBUS_PROCESS_TIME` really means nothing as the timeout is ignored.

I'm ok with reverting though if you want.
