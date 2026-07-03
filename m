From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/headscale: `ephemeral_node_inactivity_timeout` is deprecated
Date: Fri, 03 Jul 2026 06:23:32 +0000
Message-ID: <538040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538040
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `v0.29.0`  the `ephemeral_node_inactivity_timeout` option is deprecated in favor of `node.ephemeral.inactivity_timeout` [1,2].

Using any version greater than `v0.29.0` with the existing headscale module will emit this warning in journal:

```
# journalctl -u headscale 
...
Jul 02 05:25:54 ... headscale-start[6653]: 2026-07-02T05:25:54Z WRN
Jul 02 05:25:54 ... headscale-start[6653]: WARN: The "ephemeral_node_inactivity_timeout" configuration key is deprecated. Please use "node.ephemeral.inactivity_timeout" instead. "ephemeral_node_inactivity_timeout" has been removed.
...
```

~~Additionally, it can prevent headscale from starting up if new configuration is not set [3].~~ It will only emit warning at this time [4].

related: #534721
cc: @kradalby @Misterio77 

* [1] https://github.com/juanfont/headscale/blob/b0c221f3a167505f4337522ba16958701283f69d/CHANGELOG.md?plain=1#L299
* [2] https://github.com/juanfont/headscale/blob/b0c221f3a167505f4337522ba16958701283f69d/hscontrol/types/config.go#L472-L495
* [3] https://github.com/juanfont/headscale/blob/b0c221f3a167505f4337522ba16958701283f69d/hscontrol/types/config.go#L1409-L1411
* [4] https://github.com/juanfont/headscale/blob/b0c221f3a167505f4337522ba16958701283f69d/hscontrol/types/config.go#L556

---
GitHub: https://github.com/NixOS/nixpkgs/issues/538040
