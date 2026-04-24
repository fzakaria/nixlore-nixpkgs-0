From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: allow configuring test drivers regardless of test driver currently used
Date: Fri, 24 Apr 2026 08:52:26 +0000
Message-ID: <513026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513026
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## status quo

`virtualisation.memorySize` works before switching to nspawn, not after

## desired alternative

having an option that is valid to set regardless of the active test driver, e.g. `testing.qemu.virtualisation.memorySize`

## rationale

while i previously hoped the nspawn container test driver (#478109) could retain functionality of the QEMU driver surrounding seeing its display (#510228), it looks like they would not be able to offer that.

that makes porting over tests with visual components to them (e.g. headless navigation of web pages, whose structure may change by software version) a bit dicier: for the happy path, the nspawn containers would offer lower overhead (RAM, start-up time), whereas the QEMU VMs might be useful for debugging when this happy path fails.

now, whereas the nspawn container test driver might have been advertised as offering a somewhat drop-in migration from `nodes` to `containers`, configuration options differ between the test drivers: [`virtualisation.memorySize`](https://search.nixos.org/options?channel=25.11&include_modular_service_options=1&include_nixos_options=1&query=virtualisation.memorySize), for one, is accepted by the QEMU-based driver, yet not by the nspawn one.

as such, this migration might currently then involve commenting such configuration, to ensure their values would not be forgotten in the event the happy path would fail.

in a sense, that feels hacky to me tho. it feels like it would be nicer to have a configuration option one could set to configure a specific test driver, regardless of the currently active test driver.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513026
