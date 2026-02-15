From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: modular services: offer semantic interfaces to handle NixOS-specific parts
Date: Sun, 15 Feb 2026 20:04:36 +0000
Message-ID: <490813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490813
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

splitting out from https://github.com/NixOS/nixpkgs/pull/475372#pullrequestreview-3620863694, our compatibility layer PR ran into an existing option `services.redlib.openFirewall` that turned out non-trivial to port over to its modular service, in the sense that it [set a NixOS configuration option](https://github.com/NixOS/nixpkgs/pull/475372/changes#diff-7ecf0f8885e716e6265e543813b9d5088492fe793c83dba9f6616b9f02ef75ddL159-L161) rather than simply being part of the (in NixOS: systemd) service.

given that we could not just invoke this in other (non-NixOS) contexts, we should look into what cases we might run into there, and perhaps consider offering options on the modular services interface (maybe not unlike the existing `process.argv`) for such existing NixOS-specific bits, so that different execution contexts could then handle these appropriately, not unlike how systemd configuration is only set conditionally when they actually apply.
given we couldn't so much wrap all NixOS options, we'll have to figure out the scope of the problem to get a sense of what we can do here.

~~note that `openFirewall` option specifically should also need info on ports (see #490640)~~ - services probably expose port info thru an option already

---
GitHub: https://github.com/NixOS/nixpkgs/issues/490813
