From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package droplet-agent (or rather, why not)
Date: Sun, 11 Oct 2026 11:58:36 +0000
Message-ID: <572781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/572781
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So that others can find this more easily in the future: The DigitalOcean web console, based on [droplet-agent](https://github.com/digitalocean/droplet-agent) (which is not currently _not_  packaged for Nix), is just an ssh wrapper and does not allow recovery of the droplet in case ssh doesn't work. For that you need the recovery console, which doesn't need any special support in NixOS. See https://docs.digitalocean.com/products/droplets/how-to/recovery/recovery-console/ for more info.

Also:
- droplet-agent has nothing to do with `do-agent`, which is for tracking droplet metrics, and [_is_ packaged for NixOS](https://search.nixos.org/options?channel=26.05&query=do-agent&type=options#show=option%253Aservices.do-agent.enable)
- If somebody is interested in running `droplet-agent` regardless, I started packaging it [here](https://github.com/infinisil/nixpkgs/commit/4fb2ed59d241b4f8b21f7fb9439d87b04707f1d4), but it currently doesn't work because it tries to write SSH keys to a read-only dir:

  ```
  Oct 11 13:44:24 protos DropletAgent[5910]: INFO:2026/10/11 11:44:24 do_managed_keys_actioner.go:43: [DO-Managed Keys Actioner] Metadata contains 1 ssh keys and 1 dotty keys
  Oct 11 13:44:24 protos DropletAgent[5910]: INFO:2026/10/11 11:44:24 do_managed_keys_actioner.go:49: [DO-Managed Keys Actioner] Attempting to update 1 dotty keys
  Oct 11 13:44:24 protos DropletAgent[5910]: INFO:2026/10/11 11:44:24 do_managed_keys_actioner.go:70: [DO-Managed Keys Actioner] Updating 2 keys
  Oct 11 13:44:24 protos DropletAgent[5910]: ERROR:2026/10/11 11:44:24 sshmgr.go:170: failed to update keys for root:failed to write authorized_keys file: subprocess exit 1: ERROR:2026/10/11 11:44:24 log.go:57: failed to run in util mode: failed to write authorized_keys file: failed to create tmp file: failed to create file: open file failed: open /root/.ssh/authorized_keys-4226074004.dotty: read-only file system
  Oct 11 13:44:24 protos DropletAgent[5910]: INFO:2026/10/11 11:44:24 do_managed_keys_actioner.go:75: [DO-Managed Keys Actioner] Keys updated
  ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/572781
