From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] funkwhale: init at 2.0.18; nixos/funkwhale: init module
Date: Mon, 25 May 2026 08:07:26 +0000
Message-ID: <512046.rc3296869241@nixpkgs.nixlore.dev>
In-Reply-To: <512046.patch.4b07f5f523c6@nixpkgs.nixlore.dev>
References: <512046@nixpkgs.nixlore.dev> <512046.patch.4b07f5f523c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512046#discussion_r3296869241
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/funkwhale/default.nix b/nixos/tests/web-apps/funkwhale/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    machine.succeed('curl --fail http://localhost:5000/api/v2/users/login '
> +                    '--form "username=testinahat" --form "password=teast1997" '
> +                    '-H "X-CSRFToken: 00000000000000000000000000000000" '
> +                    '--cookie "csrftoken=00000000000000000000000000000000"')
> +
> +    # Typesense integration works.
> +    machine.succeed("sudo -u funkwhale funkwhale-manage generate_typesense_index")
> +    machine.wait_for_console_text("typesense\\.build_canonical_index.*succeeded")

This does not succeed and just repeats the following cycle:

```shellSession
machine # [  142.016935] typesense-start[1158]: I20260525 08:06:23.454753  1323 raft_server.cpp:692] Term: 2, pending_queue: 0, last_index: 2, committed: 2, known_applied: 2, applying: 0, pending_writes: 0, queued_writes: 0, local_sequence: 5
machine # [  142.021073] typesense-start[1158]: I20260525 08:06:23.459167  1346 raft_server.h:60] Peer refresh succeeded!
machine # [  145.290945] gunicorn[1810]: [2026-05-25 08:06:26 +0000] [1810] [INFO] 10.0.2.2:0 - "WebSocket /api/v2/activity" 403
machine # [  145.294353] gunicorn[1810]: [2026-05-25 08:06:26 +0000] [1810] [INFO] connection rejected (403 Forbidden)
machine # [  145.297750] gunicorn[1810]: [2026-05-25 08:06:26 +0000] [1810] [INFO] connection closed
machine # [  150.074307] gunicorn[1810]: [2026-05-25 08:06:31 +0000] [1810] [INFO] 10.0.2.2:0 - "WebSocket /api/v2/activity" 403
machine # [  150.077400] gunicorn[1810]: [2026-05-25 08:06:31 +0000] [1810] [INFO] connection rejected (403 Forbidden)
machine # [  150.079572] gunicorn[1810]: [2026-05-25 08:06:31 +0000] [1810] [INFO] connection closed
```
