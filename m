From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django_6: disable flaky performance test
Date: Sun, 20 Sep 2026 16:16:48 +0000
Message-ID: <565244.c5751009912@nixpkgs.nixlore.dev>
In-Reply-To: <565244@nixpkgs.nixlore.dev>
References: <565244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565244#issuecomment-5751009912
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 565244`
Commit: `77b55137898a6a73d1ef4e159058c91bc581c412`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- weblate

  ✅ 28 packages built:

- linkding
- healthchecks
- glitchtip
- netbox (netbox_4_6)
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-peering-manager
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-documents
- python314Packages.django_6
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-custom-objects
- python313Packages.django_6
- pretalx
- netboxPlugins.netbox-data-flows

---

weblate
<pre>ERROR weblate/accounts/tests/test_totp_enrollment.py::TOTPEnrollmentConcurrencyTest::test_concurrent_gets_reuse_one_pending_enrollment - django.db.utils.OperationalError: out of shared memory
ERROR weblate/workspaces/tests.py::WorkspaceViewTest::test_metric_ids_are_generated_without_replacing_uuid_primary_key - django.db.utils.OperationalError: out of shared memory
ERROR weblate/workspaces/tests.py::WorkspaceViewTest::test_workspace_settings_are_visible_to_workspace_owner - django.db.utils.OperationalError: out of shared memory
ERROR weblate/wladmin/tests.py::ManagementAccessControlTest::test_user_edit_requires_management_access_on_direct_invitations - django.db.utils.OperationalError: out of shared memory
ERROR weblate/accounts/tests/test_totp_enrollment.py::TOTPEnrollmentConcurrencyTest::test_distinct_replacements_leave_one_confirmed_device - django.db.utils.OperationalError: out of shared memory
ERROR weblate/wladmin/tests.py::ManagementAccessControlTest::test_user_edit_requires_management_access_on_direct_user_actions - django.db.utils.OperationalError: out of shared memory
ERROR weblate/utils/tests/test_checks.py::CeleryQueueTest::test_cleanup - django.db.utils.OperationalError: out of shared memory
ERROR weblate/utils/tests/test_checks.py::CeleryQueueTest::test_current - django.db.utils.OperationalError: out of shared memory
========== 3956 passed, 595 skipped, 7239 errors in 334.98s (0:05:34) ==========
stopping postgresql
waiting for server to shut down....2026-09-20 16:16:30.851 UTC [3783] LOG:  received fast shutdown request
2026-09-20 16:16:30.860 UTC [3783] LOG:  aborting any active transactions
2026-09-20 16:16:30.864 UTC [3783] LOG:  background worker &quot;logical replication launcher&quot; (PID 3792) exited with exit code 1
2026-09-20 16:16:31.694 UTC [3787] LOG:  checkpoint complete: wrote 2044 buffers (12.5%), wrote 22 SLRU buffers; 0 WAL file(s) added, 0 removed, 33 recycled; write=219.999 s, sync=0.552 s, total=220.846 s; sync files=43544, longest=0.009 s, average=0.001 s; distance=533212 kB, estimate=533212 kB; lsn=0/2AD39C48, redo lsn=0/2201D0A0
2026-09-20 16:16:31.697 UTC [3787] LOG:  shutting down
2026-09-20 16:16:31.701 UTC [3787] LOG:  checkpoint starting: shutdown immediate
.....2026-09-20 16:16:36.007 UTC [3787] LOG:  checkpoint complete: wrote 4191 buffers (25.6%), wrote 11 SLRU buffers; 0 WAL file(s) added, 0 removed, 8 recycled; write=0.197 s, sync=4.074 s, total=4.309 s; sync files=1181, longest=0.010 s, average=0.004 s; distance=144499 kB, estimate=494341 kB; lsn=0/2AD39CC0, redo lsn=0/2AD39CC0
2026-09-20 16:16:36.103 UTC [3783] LOG:  database system is shut down
 done
server stopped</pre>
