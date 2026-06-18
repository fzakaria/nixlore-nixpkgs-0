From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: Handle dbus errors
Date: Thu, 18 Jun 2026 12:16:58 +0000
Message-ID: <528308.rc3435681458@nixpkgs.nixlore.dev>
In-Reply-To: <528308.rc3431947033@nixpkgs.nixlore.dev>
References: <528308@nixpkgs.nixlore.dev> <528308.rc3431947033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528308#discussion_r3435681458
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

Well, systemd guarantees us that we'll receive a message, if we don't, then that's an upstream bug in systemd.
Additionally, we check that the map of jobs still holds jobs, which means that they are still running (finished jobs get removed by a callback inside the `process` call).

What we do here is that we start one or more jobs, and we wait for systemd to tell us that the jobs were removed (either succeeded or failed). There are timeouts inside systemd that should keep jobs from running forever. However, jobs can take a considerable amount of time, some services might have dependencies, do io, etc. But the timeout here is just the polling interval (and we write a debug message per tick). The loop exits when all jobs completed.

Your busy loop was because the dbus connection broke, and so every call to `process` just returned `Err` immediately, the jobs map never got drained, and the loop kept on retrying indefinitely.
