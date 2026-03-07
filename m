From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-swiftclient: 4.9.0 -> 4.10.0
Date: Sat, 07 Mar 2026 19:59:05 +0000
Message-ID: <497677.c4017233703@nixpkgs.nixlore.dev>
In-Reply-To: <497677@nixpkgs.nixlore.dev>
References: <497677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497677#issuecomment-4017233703
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Tests
Completions:
```
swift 
-A                                  --os_auth_url                       --os-user-domain-id
--auth                              --os-cacert                         --os_user_domain_id
auth                                --os-cert                           --os-user-domain-name
--auth-version                      --os-endpoint-type                  --os_user_domain_name
capabilities                        --os_endpoint_type                  --os-user-id
copy                                --os-help                           --os_user_id
--debug                             --os_help                           --os-username
--debug-with-secrets                --os-identity-api-version           --os_username
delete                              --os-key                            post
download                            --os-password                       --prompt
--force-auth-retry                  --os_password                       -q
-h                                  --os-project-domain-id              --quiet
--help                              --os_project_domain_id              -R
--info                              --os-project-domain-name            --retries
info                                --os_project_domain_name            -s
--insecure                          --os-project-id                     --snet
-K                                  --os_project_id                     stat
--key                               --os-project-name                   -T
list                                --os_project_name                   tempurl
--no-ssl-compression                --os-region-name                    --timeout
--os-application-credential-id      --os_region_name                    -U
--os_application_credential_id      --os-service-type                   upload
--os-application-credential-secret  --os_service_type                   --user
--os_application_credential_secret  --os-storage-url                    -v
--os-auth-token                     --os_storage_url                    -V
--os_auth_token                     --os-tenant-id                      --verbose
--os-auth-type                      --os_tenant_id                      --version
--os_auth_type                      --os-tenant-name                    
--os-auth-url                       --os_tenant_name     
```
Tests :
```
swift list default | head -n 5
.file-segments/win-2k19-datacenter-cloud-uefi-spla.qcow2/00000001
.file-segments/win-2k19-datacenter-cloud-uefi-spla.qcow2/00000002
.file-segments/win-2k19-datacenter-cloud-uefi-spla.qcow2/00000003
.file-segments/win-2k19-datacenter-cloud-uefi-spla.qcow2/00000004
.file-segments/win-2k19-datacenter-cloud-uefi-spla.qcow2/00000005
```
```
openstack container list
+---------+
| Name    |
+---------+
| r392495 |
+---------+
```## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 497677`
Commit: `4c50462215802b4b96ea7d4afb16faff4d430b4b`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist

  :white_check_mark: 13 packages built:

- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- nixpkgs-manual
- openstackclient-full
- openstackclient-full.dist
- swiftclient (python313Packages.python-swiftclient)
- swiftclient.dist (python313Packages.python-swiftclient.dist)
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)
- python314Packages.python-heatclient
- python314Packages.python-heatclient.dist
- python314Packages.python-swiftclient
- python314Packages.python-swiftclient.dist

---

Error logs: `x86_64-linux`

python314Packages.python-troveclient
<pre> - Worker 4 (17 tests) =&gt; 0:00:00.313126
 - Worker 5 (17 tests) =&gt; 0:00:00.282761
 - Worker 6 (17 tests) =&gt; 0:00:00.212957
 - Worker 7 (17 tests) =&gt; 0:00:00.199138
 - Worker 8 (17 tests) =&gt; 0:00:00.285498
 - Worker 9 (17 tests) =&gt; 0:00:00.252506
 - Worker 10 (17 tests) =&gt; 0:00:00.271587
 - Worker 11 (17 tests) =&gt; 0:00:00.309056
 - Worker 12 (17 tests) =&gt; 0:00:00.258847
 - Worker 13 (17 tests) =&gt; 0:00:00.252340
 - Worker 14 (16 tests) =&gt; 0:00:00.180658
 - Worker 15 (16 tests) =&gt; 0:00:00.149082
 - Worker 16 (16 tests) =&gt; 0:00:00.227234
 - Worker 17 (16 tests) =&gt; 0:00:00.233397
 - Worker 18 (16 tests) =&gt; 0:00:00.212858
 - Worker 19 (16 tests) =&gt; 0:00:00.196661
 - Worker 20 (16 tests) =&gt; 0:00:00.125571
 - Worker 21 (16 tests) =&gt; 0:00:00.230336
 - Worker 22 (16 tests) =&gt; 0:00:00.225640
 - Worker 23 (16 tests) =&gt; 0:00:00.182450</pre>

Troveclient is broken for another reason :
```
AttributeError: 'OpenStackHelpFormatter' object has no attribute '_format_actions_usage'
```
