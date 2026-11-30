From: "xqtc161" <xqtc161@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/networkd: changes to immutable netdev settings are not applied on system switch
Date: Mon, 30 Nov 2026 20:27:15 +0000
Message-ID: <595781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595781
X-GitHub-Login: xqtc161
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While working on #595739 I realized that changing an immutable setting like a VLAN ID of a netdev is currently not handled on system switch and no error/warning gets printed (At least for changing the VLAN ID. I did not test any other cases as of now.). This may cause users to believe their changes were applied even though the interface still retains its old config. Thus the interface's runtime state does not reflect the config even after a successful system switch.

As far as I can tell, there is nothing in systemd's dbus API to determine if an change requires a interface recreation, so if this is to be properly handled the best way to go would prob be a best-effort of defining immutable settings and checking if they were changed. 

I would be happy to discuss ways this can be handled and would love to work on a PR for this. 

(I put bug as a label because I'm unsure. Maybe this would be better tracked as an enhancement)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/595781
