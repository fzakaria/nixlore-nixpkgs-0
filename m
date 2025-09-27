From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sat, 27 Sep 2025 13:25:54 +0000
Message-ID: <446307.c3341709897@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3341709897
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After applying https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2384161176 and https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2384163782, the `crowdsec` service runs without failing.

However, it does not work correctly as if I call `cscli parsers list`, I get the following:
```
WARNING Ignoring file /etc/crowdsec/parsers/s00-raw/syslog-logs.yaml: lstat /var/lib/crowdsec/state/hub/parsers/s00-raw/crowdsecurity/syslog-logs.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/parsers/s01-parse/authelia-logs.yaml: lstat /var/lib/crowdsec/state/hub/parsers/s01-parse/LePresidente/authelia-logs.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/parsers/s01-parse/caddy-logs.yaml: lstat /var/lib/crowdsec/state/hub/parsers/s01-parse/crowdsecurity/caddy-logs.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/parsers/s01-parse/gitea-logs.yaml: lstat /var/lib/crowdsec/state/hub/parsers/s01-parse/LePresidente/gitea-logs.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/parsers/s01-parse/sshd-logs.yaml: lstat /var/lib/crowdsec/state/hub/parsers/s01-parse/crowdsecurity/sshd-logs.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/parsers/s02-enrich/dateparse-enrich.yaml: lstat /var/lib/crowdsec/state/hub/parsers/s02-enrich/crowdsecurity/dateparse-enrich.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/parsers/s02-enrich/geoip-enrich.yaml: lstat /var/lib/crowdsec/state/hub/parsers/s02-enrich/crowdsecurity/geoip-enrich.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/parsers/s02-enrich/http-logs.yaml: lstat /var/lib/crowdsec/state/hub/parsers/s02-enrich/crowdsecurity/http-logs.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/parsers/s02-enrich/public-dns-allowlist.yaml: lstat /var/lib/crowdsec/state/hub/parsers/s02-enrich/crowdsecurity/public-dns-allowlist.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/postoverflows/s00-enrich/rdns.yaml: lstat /var/lib/crowdsec/state/hub/postoverflows/s00-enrich/crowdsecurity/rdns.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/postoverflows/s01-whitelist/cdn-whitelist.yaml: lstat /var/lib/crowdsec/state/hub/postoverflows/s01-whitelist/crowdsecurity/cdn-whitelist.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/postoverflows/s01-whitelist/seo-bots-whitelist.yaml: lstat /var/lib/crowdsec/state/hub/postoverflows/s01-whitelist/crowdsecurity/seo-bots-whitelist.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/CVE-2017-9841.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/CVE-2017-9841.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/CVE-2019-18935.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/CVE-2019-18935.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/CVE-2022-26134.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/CVE-2022-26134.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/CVE-2022-35914.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/CVE-2022-35914.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/CVE-2022-37042.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/CVE-2022-37042.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/CVE-2022-40684.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/CVE-2022-40684.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/CVE-2022-41082.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/CVE-2022-41082.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/CVE-2022-41697.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/CVE-2022-41697.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/CVE-2022-42889.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/CVE-2022-42889.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/CVE-2022-44877.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/CVE-2022-44877.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/CVE-2022-46169.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/CVE-2022-46169.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/CVE-2023-22515.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/CVE-2023-22515.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/CVE-2023-22518.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/CVE-2023-22518.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/CVE-2023-49103.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/CVE-2023-49103.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/CVE-2024-0012.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/CVE-2024-0012.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/CVE-2024-38475.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/CVE-2024-38475.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/CVE-2024-9474.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/CVE-2024-9474.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/apache_log4j2_cve-2021-44228.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/apache_log4j2_cve-2021-44228.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/authelia-bf.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/LePresidente/authelia-bf.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/f5-big-ip-cve-2020-5902.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/f5-big-ip-cve-2020-5902.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/fortinet-cve-2018-13379.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/fortinet-cve-2018-13379.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/gitea-bf.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/LePresidente/gitea-bf.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/grafana-cve-2021-43798.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/grafana-cve-2021-43798.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/http-admin-interface-probing.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/http-admin-interface-probing.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/http-backdoors-attempts.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/http-backdoors-attempts.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/http-bad-user-agent.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/http-bad-user-agent.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/http-crawl-non_statics.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/http-crawl-non_statics.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/http-cve-2021-41773.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/http-cve-2021-41773.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/http-cve-2021-42013.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/http-cve-2021-42013.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/http-cve-probing.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/http-cve-probing.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/http-generic-bf.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/http-generic-bf.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/http-generic-test.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/http-generic-test.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/http-open-proxy.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/http-open-proxy.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/http-path-traversal-probing.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/http-path-traversal-probing.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/http-probing.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/http-probing.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/http-sap-interface-probing.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/http-sap-interface-probing.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/http-sensitive-files.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/http-sensitive-files.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/http-sqli-probing.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/http-sqli-probing.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/http-w00tw00t.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/ltsich/http-w00tw00t.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/http-wordpress-scan.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/http-wordpress-scan.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/http-xss-probing.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/http-xss-probing.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/jira_cve-2021-26086.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/jira_cve-2021-26086.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/netgear_rce.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/netgear_rce.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/pulse-secure-sslvpn-cve-2019-11510.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/pulse-secure-sslvpn-cve-2019-11510.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/spring4shell_cve-2022-22965.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/spring4shell_cve-2022-22965.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/ssh-bf.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/ssh-bf.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/ssh-cve-2024-6387.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/ssh-cve-2024-6387.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/ssh-generic-test.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/ssh-generic-test.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/ssh-refused-conn.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/ssh-refused-conn.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/ssh-slow-bf.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/ssh-slow-bf.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/thinkphp-cve-2018-20062.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/thinkphp-cve-2018-20062.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/vmware-cve-2022-22954.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/vmware-cve-2022-22954.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/scenarios/vmware-vcenter-vmsa-2021-0027.yaml: lstat /var/lib/crowdsec/state/hub/scenarios/crowdsecurity/vmware-vcenter-vmsa-2021-0027.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/contexts/bf_base.yaml: lstat /var/lib/crowdsec/state/hub/contexts/crowdsecurity/bf_base.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/contexts/http_base.yaml: lstat /var/lib/crowdsec/state/hub/contexts/crowdsecurity/http_base.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/collections/authelia.yml: lstat /var/lib/crowdsec/state/hub/collections/LePresidente/authelia.yml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/collections/base-http-scenarios.yaml: lstat /var/lib/crowdsec/state/hub/collections/crowdsecurity/base-http-scenarios.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/collections/caddy.yaml: lstat /var/lib/crowdsec/state/hub/collections/crowdsecurity/caddy.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/collections/gitea.yml: lstat /var/lib/crowdsec/state/hub/collections/LePresidente/gitea.yml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/collections/http-cve.yaml: lstat /var/lib/crowdsec/state/hub/collections/crowdsecurity/http-cve.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/collections/linux.yaml: lstat /var/lib/crowdsec/state/hub/collections/crowdsecurity/linux.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/collections/sshd.yaml: lstat /var/lib/crowdsec/state/hub/collections/crowdsecurity/sshd.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/collections/whitelist-good-actors.yaml: lstat /var/lib/crowdsec/state/hub/collections/crowdsecurity/whitelist-good-actors.yaml: no such file or directory 
──────────────────────────────────────
 PARSERS                              
──────────────────────────────────────
 Name  📦 Status  Version  Local Path 
──────────────────────────────────────
──────────────────────────────────────
```
