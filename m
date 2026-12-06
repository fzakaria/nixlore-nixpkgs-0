From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Sun, 06 Dec 2026 15:35:35 +0000
Message-ID: <552103.c7459982378@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-7459982378
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the work on this PR! I'm running it (pinned to `08a36c1`, the current head) together with Stalwart 1.2.0 from nixos-26.11 on a production mail server with `services.stalwart.provision`. While doing so I noticed that Stalwart doesn't log anything at all under 1.x.

### Findings

- Since the installation, the journal has only held systemd's start and stop lines. There is no log file either, so rejections and delivery errors are invisible.
- The module sets the `tracer.journal` default only in the branch for versions before 0.16. For 1.x no tracer is configured, because 1.x reads tracers from the database and not from `config.json`.
- Without a tracer, Stalwart creates a log tracer for `/var/log/stalwart` by itself on first start (`crates/common/src/manager/defaults.rs`).
- The unit has `ProtectSystem=strict`, only `dataDir` is writable, and there is no `LogsDirectory`. So the default tracer cannot write, and no error message shows up.

### Suggestion

Either of the two options (or both) would fix this:

1. **Create a journal tracer by default for 1.x** (e.g. as a default in `provision`). This matches the previous behaviour from 26.05 on (journal, level `info`).
2. **Set `LogsDirectory = "stalwart"` in the unit**, so that at least Stalwart's built-in default tracer works.

Optionally, `stalwart.md` could mention that tracers under 1.x are configured via `provision.objects.Tracer`.

### Pitfall with the workaround

If you create a journal tracer through provisioning with `reconcile = true` and `match = "*"`, every provision run adds *another* journal tracer. Stalwart stores default fields (`lossy`, `events`, `eventsPolicy`) that are not in the plan, so the matching doesn't recognise the existing object. From the second run on, the reload then fails with `Only one journal tracer is allowed`, and the provision unit fails.

With `match = [ "enable" ]` it works, because `stalwart-cli` matches within the variant (`@type`). This is the configuration I'm using now:

```nix
services.stalwart.provision.objects.Tracer = {
  reconcile = true;
  match = [ "enable" ];
  objects.journal = {
    "@type" = "Journal";
    enable = true;
    level = "info";
  };
};
```

If the module ships a default (option 1), it should probably use a `match` like this too, so it doesn't run into the same duplicate problem.

---

I used Claude Code to investigate this and to translate my German text.
