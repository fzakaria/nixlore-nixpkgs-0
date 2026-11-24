From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: use EnqueueUnitJobMany() for units
Date: Tue, 24 Nov 2026 23:18:13 +0000
Message-ID: <586729.rc4687868633@nixpkgs.nixlore.dev>
In-Reply-To: <586729.rc4686123321@nixpkgs.nixlore.dev>
References: <586729@nixpkgs.nixlore.dev> <586729.rc4686123321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586729#discussion_r4687868633
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
> @@ -1756,6 +1790,145 @@ dry-activate: show what would be done if this configuration were activated
> [...]
> +                .unwrap_or(false) =>
> +        {
> +            for unit in units {
> +                match op.execute(systemd, unit) {
> +                    Ok(path) => {
> +                        submitted_jobs
> +                            .borrow_mut()
> +                            .insert(path.to_owned(), Job::Stop);

WAIT... so I actually tested this code-path via the cycle test-case. However, `block_on_jobs` consumes `submitted_jobs` and this doesn't seem to care about the Job enum:

```rust
    while !submitted_jobs.borrow().is_empty() {
        log::debug!(
            "waiting for submitted jobs to finish, still have {} job(s)",
            submitted_jobs.borrow().len()
        );
        _ = conn
            .process(DBUS_PROCESS_TIME)
            .context("Failed to process dbus messages while waiting for jobs")?;
    }
```

So yeah, going to fix it anyways, but the tests already make sure the fallback is working in both directions due to the switching back and forth into a generation with a cyclic dependency.
