From: "michaelglass" <michaelglass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mise: 2026.6.5 -> 2026.6.11
Date: Wed, 24 Jun 2026 07:40:22 +0000
Message-ID: <533304.c4786974089@nixpkgs.nixlore.dev>
In-Reply-To: <533304@nixpkgs.nixlore.dev>
References: <533304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533304#issuecomment-4786974089
X-GitHub-Login: michaelglass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this appears to have broken Darwin. Fixed upstream though https://github.com/jdx/mise/pull/10519

error
```
error: Cannot build '/nix/store/p2013wrqqbjf86lqiqv8zd96562wf4x9-mise-2026.6.11.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/03jl7isp4nxp05s0kld1csj52wsz2ac2-mise-2026.6.11
       Last 25 log lines:
       > test versions_host::tests::test_valid_github_release_tag ... ok(B
       > test versions_host::tests::test_version_list_url_uses_static_asset_path ... ok(B
       > test versions_host::tests::test_versions_host_error_message_caps_body ... ok(B
       > test versions_host::tests::test_versions_host_error_message_includes_body ... ok(B
       > test versions_host::tests::test_versions_host_error_message_uses_generic_label_for_other_statuses ... ok(B
       > test versions_host::tests::test_versions_host_log_context_fields_quotes_spaces ... ok(B
       > test versions_host::tests::test_versions_host_log_context_redacts_full_url_credentials ... ok(B
       >
       > failures:
       >
       > ---- oci::layer::tests::preserve_metadata_dir_layer_keeps_special_permission_bits stdout ----
       >
       > thread 'oci::layer::tests::preserve_metadata_dir_layer_keeps_special_permission_bits' (33560373) panicked at src/oci/layer.rs:712:17:
       > assertion `left == right` failed: mode for bin/helper
       >   left: 493
       >  right: 2541
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       >
       >
       > failures:
       >     oci::layer::tests::preserve_metadata_dir_layer_keeps_special_permission_bits
       >
       > test result: FAILED(B. 1349 passed; 1 failed; 0 ignored; 0 measured; 3 filtered out; finished in 3.62s
       >
       > error: test failed, to rerun pass `--bin mise`
```
