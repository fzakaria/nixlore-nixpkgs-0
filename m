From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zoom-us: 7.1.5.4332 -> 7.2.1.5760, fix missing libuuid and trim the FHS environment
Date: Fri, 02 Oct 2026 07:32:14 +0000
Message-ID: <568883.rc4163714602@nixpkgs.nixlore.dev>
In-Reply-To: <568883.patch.bdd15b5e11c9@nixpkgs.nixlore.dev>
References: <568883@nixpkgs.nixlore.dev> <568883.patch.bdd15b5e11c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568883#discussion_r4163714602
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/zoom-us.nix b/nixos/tests/zoom-us.nix
> @@ -10,11 +10,35 @@
> [...]
> -    machine.wait_for_window("Zoom Workplace")
> +    machine.execute("zoom > /tmp/zoom-us.log 2>&1 & echo $! > /tmp/zoom-us.pid")
> +
> +    # Zoom should open its main window shortly after startup. Poll for it, but
> +    # stop as soon as the launcher process exits (for example because of a
> +    # missing shared library) instead of waiting for the whole window timeout.
> +    deadline = time.time() + 120
> +    while "Zoom Workplace" not in machine.get_window_names():

The old `wait_for_window("Zoom Workplace")` used a regex *search*, so it also matched titles containing that substring. The new exact list membership is stricter and could break if the window title gains a suffix. Would you consider a small substring predicate to preserve the old tolerance? e.g.

```python
def has_zoom_window():
    return any("Zoom Workplace" in name for name in machine.get_window_names())
```

then use `while not has_zoom_window():` and `if not has_zoom_window():` at the two checks.
