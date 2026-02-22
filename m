From: "peterkmet" <peterkmet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sun, 22 Feb 2026 19:57:41 +0000
Message-ID: <446307.c3941613972@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3941613972
X-GitHub-Login: peterkmet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @peterkmet since the pending changes I had have been merged in [ba52755](https://github.com/NixOS/nixpkgs/commit/ba5275501956fbe963a73e9a567e2f8d7c341aa3), and considering my remarks above, do you still have any problems ?
> 
> Thanks for any feedback. It would be nice to get this merged before the next NixOS release.

Hi James,

today I spent some time playing with new module, here are my findings:

Disclaimer

I am relatively new to NixOS, so much of my testing and current workarounds were developed through trial and error. Some of the solutions I am using might not follow NixOS best practices, and I am open to suggestions on how these should be implemented "the right way" within the module's architecture.

Tested Version:

PR: [NixOS/nixpkgs#311140](https://github.com/NixOS/nixpkgs/pull/311140)
Source: https://github.com/TornaxO7/nixpkgs/tree/crowdsec
Current Commit: 0417643f05359a0f9247f1233816a7f92021570d
Fetch Hash: 0f5r71vlkkjg57j4nqskmf0z2670r0l4pbcf9fybr0phrjp8fl7r
    
**1. The "Cold Start" Issue (CAPI & Community Blocklists)**

Observation: On a fresh installation (tested on a clean Hetzner VM), the engine successfully registers with CAPI (cscli capi status is OK), but no community decisions are downloaded, even after significant wait time.

Enrollment Context: I noticed that the community list is pulled immediately only if the instance is manually enrolled in the CrowdSec Console. While I see the recommendation to use services.crowdsec.settings.console.enrollKeyFile, I did not use it during this test to see the "out-of-the-box" behavior for a new user without a console account.

Problem: If enrollment is effectively mandatory to receive the community blocklist, it should be clearly documented. Ideally, the module should still provide protection for "anonymous" instances, as they are currently left unprotected by global data for an extended period after installation.

**2. Caddy Logs Acquisition & Permissions Trap**
Issue: CrowdSec fails to read Caddy logs despite the crowdsec user being added to the caddy group.

Technical Detail: Caddy creates logs with 600 permissions (read/write for owner only). Since files are owned by caddy and group permissions are 0, group membership for crowdsec provides no access.

Proposed Solution: The module could implement an ACL (Access Control List) via systemd.tmpfiles.rules to grant the crowdsec user read access (e.g., setfacl -m u:crowdsec:r /var/log/caddy/*.log). Alternatively, supporting log acquisition via systemd-journald might bypass these permission issues entirely.

**3. Installation Resource Exhaustion (Hetzner 4GB RAM)**

Observation: Attempting to install NixOS with the CrowdSec module enabled in a single initial step caused the system to hang/freeze.

Workaround: I had to perform a base NixOS install first and then add CrowdSec in a second nixos-rebuild step. This might indicate a resource spike during the initial service activation on lower-spec machines.

**4. UX Improvement: Simplified Whitelisting**

Current Trial/Error Method: I am currently forcing a whitelist by manually injecting YAML into environment.etc, which feels overly complex and brittle for a NixOS module:

```
    environment.etc."crowdsec/parsers/s02-enrich/my-whitelist.yaml".text = ''
      name: crowdsecurity/my-whitelist
      whitelist:
        expression:
          - evt.Meta.source_ip == 'xx.xx.xx.xx'
          - IpInRange(evt.Meta.source_ip, 'xx.xx.0.0/16')
    '';
```

Proposal: A native Nix option to abstract this (e.g., services.crowdsec.whitelist.ips = [ "..." ];) would be much more user-friendly.
```
services.crowdsec.whitelists = {
  management = {
    reason = "private management network";
    ips = [ "1.2.3.4" "5.6.7.8" ];
    ranges = [ "192.168.1.0/24" "10.0.0.0/8" ];
  };
};
```
**5. Feature Suggestion: Native 3rd Party Blacklist Support**

Current Trial/Error Method: I’ve implemented a custom oneshot systemd service to fetch the Turris Sentinel Greylist and import it via cscli. It works, but it’s a "hacky" way to handle it:

```
  systemd.services."turris-greylist" = {
    description = "Import Turris Sentinel Greylist";
    serviceConfig.Type = "oneshot";
    path = [ crowdsecPkg pkgs.curl pkgs.gawk pkgs.gnugrep ];
    script = ''
      curl -sL https://view.sentinel.turris.cz/greylist-data/greylist-latest.csv \
        | grep 'http' \
        | grep -v '^#' \
        | awk -F',' '{print $1}' \
        > /var/lib/crowdsec/turris-http.txt
      cscli decisions import -i /var/lib/crowdsec/turris-http.txt --scope ip --reason "turris-greylist" --type ban --duration 2h --format values
      rm -f /var/lib/crowdsec/turris-http.txt
    '';
  };
```

Proposal: Adding a declarative way to define external blacklist URLs directly in the module configuration would significantly improve the module's value as a security orchestrator.
```
services.crowdsec.externalBlacklists = [
  {
    name = "turris-greylist";
    url = "https://view.sentinel.turris.cz/greylist-data/greylist-latest.csv";
    refreshInterval = "2h";  # systemd timer syntax
    columnSeparator = ",";   # separator (comma, tab, space)
    ipColumn = 1;            # which column contains the IP (1st, 2nd...)
    skipLines = 1;           # skip header rows
    reason = "imported-from-turris";
  }
];
```

**Final Verdict**

The module is a great step forward and the core services work well. However, the "out-of-the-box" experience regarding community data and log permissions needs refinement to be truly production-ready for the NixOS community.

here is my crowdsec.nix https://pastebin.com/Pbqj8swE
