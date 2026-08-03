From: "uwu-420" <uwu-420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nextcloud: support multiple instances
Date: Mon, 03 Aug 2026 14:02:52 +0000
Message-ID: <548831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548831
X-GitHub-Login: uwu-420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to implement support for running several independent Nextcloud instances on one NixOS host. Before starting a large refactor, I would like the Nextcloud team's view on the interface and compatibility approach.

The conservative option I see is to keep `services.nextcloud.*` as the existing instance and add `services.nextcloud.instances.<name>` for additional instances. Both interfaces could feed one internal per-instance implementation. The existing instance would keep its current names and paths, while named instances would use distinct names and paths for managed resources such as the user, state and runtime directories, locally created database and database user, Redis server, PHP-FPM pool, credential runtime directory, systemd units and timers, OCC wrapper, and Nginx virtual host.

Another option is to add a Nextcloud modular service imported through [`system.services.<name>`](https://nixos.org/manual/nixos/unstable/#modular-services), alongside the existing module. The current [contributor guidance](https://github.com/NixOS/nixpkgs/blob/master/nixos/README-modular-services.md) says this framework is still in development and cautions against using a modular service to implement a widely used NixOS module, so I would only choose that with agreement here. Progress and open questions are tracked in #428084.

I would add a focused NixOS VM test with one instance using the current interface and one using the new interface. It would verify distinct setup, state and data directories, locally created databases, Redis and PHP-FPM sockets, systemd units, OCC wrappers, and HTTP endpoints.

Would the team be interested in reviewing this work? If so, should I use the compatibility-preserving `instances` design, explore a modular service alongside the current module, or take another direction?

cc @bachp @britter @dotlambda @Ma27 @provokateurin @staticdev

Assisted-by: OpenAI Codex (GPT-5)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/548831
