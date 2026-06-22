From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openstackclient: create server fails with latest version
Date: Mon, 22 Jun 2026 07:00:20 +0000
Message-ID: <532596.c4765709733@nixpkgs.nixlore.dev>
In-Reply-To: <532596@nixpkgs.nixlore.dev>
References: <532596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532596#issuecomment-4765709733
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I've noticed a version and hashing inconsistency in osc-lib. I forgot to include this change in the MR.

```diff
diff --git a/pkgs/development/python-modules/osc-lib/default.nix b/pkgs/development/python-modules/osc-lib/default.nix
index d36ea86e78f5..4f3d35eba774 100644
--- a/pkgs/development/python-modules/osc-lib/default.nix
+++ b/pkgs/development/python-modules/osc-lib/default.nix
@@ -25,10 +25,10 @@ buildPythonPackage rec {
     owner = "openstack";
     repo = "osc-lib";
     tag = version;
-    hash = "sha256-HYRm3GdgGUZqi7sqe2wmni2t0t7Ox3qJAukGABKPoyY=";
+    hash = "sha256-XwOJSd3k/74FvSZGveSTjH+KGLlQ2jNbk8GrTzFhbL0=";
   };
```

By updating the hash, this problem seems to be solved.

But the update of `cryptography` (#516859) seems to add a lot a errors :

```
openstack server create test --image "Debian 13 trixie" --flavor "a1-ram2-disk20-perf1" --network "ext-net1" --key-name "yubi-vinetos-ik" 
Could not load 'keypair_create': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'keypair_delete': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'keypair_list': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'keypair_show': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'image_add_project': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'image_create': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'image_delete': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'image_import': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'image_list': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'image_member_get': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'image_member_list': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'image_remove_project': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'image_save': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'image_set': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'image_show': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'image_stage': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'image_stores_list': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'image_unset': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'baremetal_create': No module named 'rpds.rpds'
Could not load 'coe_cluster_config': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'coe_cluster_create': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'coe_cluster_delete': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'coe_cluster_list': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'coe_cluster_resize': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'coe_cluster_show': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'coe_cluster_template_create': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'coe_cluster_template_delete': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'coe_cluster_template_list': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'coe_cluster_template_show': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'coe_cluster_template_update': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'coe_cluster_update': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'coe_cluster_upgrade': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'coe_nodegroup_create': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'coe_nodegroup_delete': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'coe_nodegroup_list': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'coe_nodegroup_show': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'coe_nodegroup_update': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'coe_quotas_create': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'coe_quotas_delete': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'coe_quotas_list': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'coe_quotas_show': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
Could not load 'coe_quotas_update': /nix/store/vhhc27p6gkpm7vg68c9p6h2s2qlrl45h-python3.14-cryptography-48.0.0/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
+-------------------------------------+---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| Field                               | Value                                                                                                                                                                                                                                             |
+-------------------------------------+---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| OS-DCF:diskConfig                   | MANUAL                                                                                                                                                                                                                                            |
| OS-EXT-AZ:availability_zone         | az-1                                                                                                                                                                                                                                              |
| OS-EXT-SRV-ATTR:host                | None                                                                                                                                                                                                                                              |
| OS-EXT-SRV-ATTR:hostname            | test                                                                                                                                                                                                                                              |
| OS-EXT-SRV-ATTR:hypervisor_hostname | None                                                                                                                                                                                                                                              |
| OS-EXT-SRV-ATTR:instance_name       | None                                                                                                                                                                                                                                              |
| OS-EXT-SRV-ATTR:kernel_id           | None                                                                                                                                                                                                                                              |
| OS-EXT-SRV-ATTR:launch_index        | None                                                                                                                                                                                                                                              |
| OS-EXT-SRV-ATTR:ramdisk_id          | None                                                                                                                                                                                                                                              |
| OS-EXT-SRV-ATTR:reservation_id      | None                                                                                                                                                                                                                                              |
| OS-EXT-SRV-ATTR:root_device_name    | None                                                                                                                                                                                                                                              |
| OS-EXT-SRV-ATTR:user_data           | None                                                                                                                                                                                                                                              |
| OS-EXT-STS:power_state              | N/A                                                                                                                                                                                                                                               |
| OS-EXT-STS:task_state               | scheduling                                                                                                                                                                                                                                        |
| OS-EXT-STS:vm_state                 | building                                                                                                                                                                                                                                          |
| OS-SRV-USG:launched_at              | None                                                                                                                                                                                                                                              |
| OS-SRV-USG:terminated_at            | None                                                                                                                                                                                                                                              |
| accessIPv4                          | None                                                                                                                                                                                                                                              |
| accessIPv6                          | None                                                                                                                                                                                                                                              |
| addresses                           | N/A                                                                                                                                                                                                                                               |
| adminPass                           | L66vte2f4VzY                                                                                                                                                                                                                                      |
| config_drive                        | None                                                                                                                                                                                                                                              |
| created                             | 2026-06-22T07:37:25Z                                                                                                                                                                                                                              |
| description                         | None                                                                                                                                                                                                                                              |
| flavor                              | description=, disk='20', ephemeral='0', extra_specs.hw:cpu_sockets='1', extra_specs.quota:disk_read_bytes_sec='209715200', extra_specs.quota:disk_read_iops_sec='500', extra_specs.quota:disk_write_bytes_sec='209715200',                        |
|                                     | extra_specs.quota:disk_write_iops_sec='500', id='a1-ram2-disk20-perf1', is_disabled=, is_public='True', location=, name='a1-ram2-disk20-perf1', original_name='a1-ram2-disk20-perf1', ram='2048', rxtx_factor=, swap='0', vcpus='1'               |
| hostId                              | None                                                                                                                                                                                                                                              |
| host_status                         | None                                                                                                                                                                                                                                              |
| id                                  | 14a1427f-a6a9-4415-b63e-d504ea809859                                                                                                                                                                                                              |
| image                               | Debian 13 trixie (b92a437b-fe59-4123-b643-d66605349c07)                                                                                                                                                                                           |
| key_name                            | yubi-vinetos-ik                                                                                                                                                                                                                                   |
| locked                              | None                                                                                                                                                                                                                                              |
| locked_reason                       | None                                                                                                                                                                                                                                              |
| name                                | test                                                                                                                                                                                                                                              |
| pinned_availability_zone            | az-1                                                                                                                                                                                                                                              |
| progress                            | None                                                                                                                                                                                                                                              |
| project_id                          | 6f3a648f5179422cb5387892f4fa715e                                                                                                                                                                                                                  |
| properties                          | None                                                                                                                                                                                                                                              |
| security_groups                     | name='default'                                                                                                                                                                                                                                    |
| server_groups                       | None                                                                                                                                                                                                                                              |
| status                              | BUILD                                                                                                                                                                                                                                             |
| tags                                |                                                                                                                                                                                                                                                   |
| trusted_image_certificates          | None                                                                                                                                                                                                                                              |
| updated                             | 2026-06-22T07:37:25Z                                                                                                                                                                                                                              |
| user_id                             | 39191c7a2ec3467a8ac8ba0195fe725c                                                                                                                                                                                                                  |
| volumes_attached                    |                                                                                                                                                                                                                                                   |
+-------------------------------------+---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
```

I am not sure what the correct ways to fix this is.  
I think we have to update osc-lib and ignore these errors until upstream update theses clients.


FYI @anthonyroussel @SuperSandro2000
