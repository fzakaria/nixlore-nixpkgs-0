From: "agowa" <agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: virtiofsd missing as dependency
Date: Sun, 17 May 2026 14:05:34 +0000
Message-ID: <517409.c4470916576@nixpkgs.nixlore.dev>
In-Reply-To: <517409@nixpkgs.nixlore.dev>
References: <517409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517409#issuecomment-4470916576
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still doesn't work with your configuration as well. It behaves exactly the same.

Here is the journalctl entry
```
Mai 17 16:03:43 PC-001 ovs-vsctl[21473]: ovs|00001|vsctl|INFO|Called as ovs-vsctl --timeout=5 -- --may-exist add-port ovsbr0 vnet5 -- set Port vnet5 other_config:transient=true vlan_mode=native-untagged tag=10 tag=10 -- set Interface vnet5 "external-ids:attached-mac=\"52:54:00:d0:85:b5\"" -- set Interface vnet5 "external-ids:iface-id=\"e7b9fa4a-3784-4726-8a72-17c6affd5e30\"" -- set Interface vnet5 "external-ids:vm-id=\"f23f4406-8802-4b67-956f-1d7fc0d3a7a1\"" -- set Interface vnet5 external-ids:iface-status=active
Mai 17 16:03:43 PC-001 ovs-vswitchd[5568]: ovs|00058|bridge|INFO|bridge ovsbr0: added interface vnet5 on port 10
Mai 17 16:03:43 PC-001 kernel: vnet5: entered promiscuous mode
Mai 17 16:03:43 PC-001 systemd-networkd[5874]: vnet5: Link UP
Mai 17 16:03:43 PC-001 systemd-networkd[5874]: vnet5: Gained carrier
Mai 17 16:03:43 PC-001 .libvirtd-wrapp[5891]: Domain id=7 name='win11-test' uuid=f23f4406-8802-4b67-956f-1d7fc0d3a7a1 is tainted: high-privileges
Mai 17 16:03:43 PC-001 systemd-machined[5315]: New machine qemu-7-win11-test.
Mai 17 16:03:43 PC-001 systemd[1]: Started Virtual Machine qemu-7-win11-test.
Mai 17 16:03:44 PC-001 .libvirtd-wrapp[5891]: internal error: virtiofsd died unexpectedly
Mai 17 16:03:44 PC-001 systemd-networkd[5874]: vnet5: Link DOWN
Mai 17 16:03:44 PC-001 systemd-networkd[5874]: vnet5: Lost carrier
Mai 17 16:03:44 PC-001 kernel: vnet5 (unregistering): left promiscuous mode
Mai 17 16:03:44 PC-001 ovs-vswitchd[5568]: ovs|00059|bridge|INFO|bridge ovsbr0: deleted interface vnet5 on port 10
Mai 17 16:03:44 PC-001 ovs-vswitchd[5568]: ovs|00060|bridge|WARN|could not open network device vnet5 (No such device)
Mai 17 16:03:44 PC-001 systemd[1]: machine-qemu\x2d7\x2dwin11\x2dtest.scope: Deactivated successfully.
Mai 17 16:03:44 PC-001 systemd-machined[5315]: Machine qemu-7-win11-test terminated.
Mai 17 16:03:44 PC-001 ovs-vsctl[21483]: ovs|00001|vsctl|INFO|Called as ovs-vsctl --timeout=5 -- --if-exists del-port vnet5
```
