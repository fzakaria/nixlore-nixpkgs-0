From: "defangdevs" <defangdevs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ec2: fetch-ec2-metadata reports success after 10/10 IMDSv2 token-validation 401s, silently skipping user-data
Date: Fri, 17 Jul 2026 09:23:28 +0000
Message-ID: <542874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542874
X-GitHub-Login: defangdevs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`fetch-ec2-metadata.service` (from `nixos/modules/virtualisation/amazon-init.nix` / `ec2-metadata-fetcher`) can exit **successfully having fetched nothing**, which downstream makes `amazon-init` silently skip applying EC2 user-data: the instance stays on the vanilla AMI configuration while every unit reports green.

Observed on a fresh EC2 launch of the official NixOS 25.11 AMI (us-west-2, aarch64, `t4g.small`, IMDSv2): the IMDSv2 token PUT appeared to succeed, but **all 10 token-validation attempts returned HTTP 401**, after which the script proceeded to fetch each metadata path anyway — every one 401'd — and the unit finished with exit 0:

```
fetch-ec2-metadata-start[863]: (attempt 10/10) validating the EC2 instance metadata service v2 token...
fetch-ec2-metadata-start[959]: curl: (22) The requested URL returned error: 401
fetch-ec2-metadata-start[863]: getting EC2 instance metadata...
fetch-ec2-metadata-start[961]: curl: (22) The requested URL returned error: 401
fetch-ec2-metadata-start[963]: curl: (22) The requested URL returned error: 401
fetch-ec2-metadata-start[964]: curl: (22) The requested URL returned error: 401
fetch-ec2-metadata-start[965]: curl: (22) The requested URL returned error: 401
systemd[1]: Finished fetch-ec2-metadata.service.
```

`/etc/ec2-metadata/user-data` was consequently never written, and:

```
amazon-init-start[992]: attempting to fetch configuration from EC2 user data...
amazon-init-start[992]: /etc/ec2-metadata/user-data: No such file or directory
amazon-init-start[992]: no user data is available
systemd[1]: Finished Reconfigure the system from EC2 userdata on startup.
```

Both units "Finished" → nothing (console, `systemctl`, CloudFormation) indicates the machine ignored its user-data. A later stop/start of the same instance fetched metadata fine, so the 401s look like a transient early-boot IMDS condition — but the failure mode is permanent for the boot that matters (first boot), because most amazon-init consumers disable it after first apply and most users terminate a "broken" instance rather than reboot it.

### Expected behavior

If the IMDSv2 token cannot be validated after all retries, `fetch-ec2-metadata.service` should **fail** (letting `Restart`/dependencies/operators see it) or retry the token acquisition from scratch — not proceed to issue unauthenticated requests, collect 401s, and report success. At minimum, `amazon-init` finding no user-data file when `fetch-ec2-metadata` logged auth failures deserves a non-zero exit.

### Steps to reproduce

Race-dependent; we hit it twice in ~5 fresh launches that day (both Spot and on-demand shapes) via CloudFormation-launched official AMIs with user-data containing a NixOS configuration. No reliable reproducer; the journal excerpts above identify the code path.

### Metadata

- NixOS 25.11 official AMI, aarch64-linux, us-west-2, IMDSv2.
- Downstream context and full investigation: https://github.com/defangdevs/agent-box/issues/106

---
GitHub: https://github.com/NixOS/nixpkgs/issues/542874
