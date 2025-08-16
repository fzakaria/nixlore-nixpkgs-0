From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm_1_7: 1.7.1 -> 1.7.3
Date: Sat, 16 Aug 2025 02:25:19 +0000
Message-ID: <434044.c3193269451@nixpkgs.nixlore.dev>
In-Reply-To: <434044@nixpkgs.nixlore.dev>
References: <434044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434044#issuecomment-3193269451
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marking draft since both tests are failing.

### kanidm_1_7.tests.kanidm

unixd issues?

```
vm-test-run-kanidm> client: (finished: sending keys 'Password1_cZPEwpCWvrReripJmAZdmVIZd8HHoHcl\n', in 0.44 seconds)
vm-test-run-kanidm> client: waiting for success: systemctl is-active user@$(id -u testuser).service
vm-test-run-kanidm> client # [   24.444538] unix_chkpwd[1075]: check pass; user unknown
vm-test-run-kanidm> client # [   24.445758] unix_chkpwd[1075]: password check failed for user (testuser)
vm-test-run-kanidm> client # [   24.446941] login[1021]: pam_unix(login:auth): authentication failure; logname=LOGIN uid=0 euid=0 tty=/dev/tty2 ruser= rhost=  user=testuser
```

### kanidm_1_7.tests.kanidm-with-provisioning

sorry, logs are cropped here a bit. Seems to be an issue with the provisioning code, but not 100% sure.

```
vm-test-run-kanidm-provisioning> provision # [   11.817736] kanidmd[938]: a5ecc5d8-45c2-4fc0-b90d-d35b7f1885af ERROR       ┕━ 🚨 [error]: Invalid identity: NotAuthenticatd
vm-test-run-kanidm-provisioning> provision # [   11.835529] xxrgyza4n1avfklagbg16bwir4fg9p4w-post-start[1014]: 📜 Using config file: "/nix/store/7f3s27s2sl0v50ayrfcnz3jn6"
vm-test-run-kanidm-provisioning> provision # [   11.838129] xxrgyza4n1avfklagbg16bwir4fg9p4w-post-start[1014]: Ignoring env var KANIDM_RECOVER_ACCOUNT_PASSWORD
vm-test-run-kanidm-provisioning> provision # [   11.840200] kanidmd[938]: 00000000-0000-0000-0000-000000000000 INFO     ｉ [info]: Allowing admin socket access | pid: Som)
vm-test-run-kanidm-provisioning> provision # [   11.854241] kanidmd[938]: 2e468b17-aee3-4ce1-ae5e-b96c0d42a1d1 INFO     handle_admin_client_request [ 12.2ms | 8.18% / 100]
vm-test-run-kanidm-provisioning> provision # [   11.855648] kanidmd[938]: 2e468b17-aee3-4ce1-ae5e-b96c0d42a1d1 INFO     ┝━ handle_admin_recover_account [ 11.2ms | 91.82% "
vm-test-run-kanidm-provisioning> provision # [   11.857796] kanidmd[938]: 2e468b17-aee3-4ce1-ae5e-b96c0d42a1d1 ERROR    │  ┝━ 🚨 [error]: Ava len > 1 on single value attr1
vm-test-run-kanidm-provisioning> provision # [   11.859965] kanidmd[938]: 2e468b17-aee3-4ce1-ae5e-b96c0d42a1d1 ERROR    │  ┝━ 🚨 [error]: Schema Violation in validation o1
vm-test-run-kanidm-provisioning> provision # [   11.861947] kanidmd[938]: 2e468b17-aee3-4ce1-ae5e-b96c0d42a1d1 ERROR    │  ┕━ 🚨 [error]:  | err: SchemaViolation(InvalidA)
vm-test-run-kanidm-provisioning> provision # [   11.864129] kanidmd[938]: 2e468b17-aee3-4ce1-ae5e-b96c0d42a1d1 ERROR    ┕━ 🚨 [error]: error during recover-account | err:)
vm-test-run-kanidm-provisioning> provision # [   11.865820] xxrgyza4n1avfklagbg16bwir4fg9p4w-post-start[1014]: Logging pipeline completed shutdown
vm-test-run-kanidm-provisioning> provision # [   11.877897] xxrgyza4n1avfklagbg16bwir4fg9p4w-post-start[1021]: 📜 Using config file: "/nix/store/7f3s27s2sl0v50ayrfcnz3jn6"
vm-test-run-kanidm-provisioning> provision # [   11.880155] xxrgyza4n1avfklagbg16bwir4fg9p4w-post-start[1021]: Ignoring env var KANIDM_RECOVER_ACCOUNT_PASSWORD
vm-test-run-kanidm-provisioning> provision # [   11.881686] kanidmd[938]: 00000000-0000-0000-0000-000000000000 INFO     ｉ [info]: Allowing admin socket access | pid: Som)
vm-test-run-kanidm-provisioning> provision # [   11.893817] systemd[1]: suid-sgid-wrappers.service: Deactivated successfully.
vm-test-run-kanidm-provisioning> provision # [   11.894747] systemd[1]: Finished Create SUID/SGID Wrappers.
vm-test-run-kanidm-provisioning> provision # [   11.902564] kanidmd[938]: f9e77e05-ab73-4a65-a6f8-bfb301c88c04 INFO     handle_admin_client_request [ 19.4ms | 0.11% / 100]
vm-test-run-kanidm-provisioning> provision # [   11.903805] kanidmd[938]: f9e77e05-ab73-4a65-a6f8-bfb301c88c04 INFO     ┕━ handle_admin_recover_account [ 19.4ms | 99.89% "
vm-test-run-kanidm-provisioning> provision # [   11.905389] xxrgyza4n1avfklagbg16bwir4fg9p4w-post-start[1021]: Logging pipeline completed shutdown
vm-test-run-kanidm-provisioning> provision # [   11.966144] kanidmd[938]: 0660f8c3-79a8-4d1a-9831-df986c30130c INFO     request [ 1.77ms | 17.35% / 100.00% ] method: POST1
vm-test-run-kanidm-provisioning> provision # [   11.967629] kanidmd[938]: 0660f8c3-79a8-4d1a-9831-df986c30130c INFO     ┝━ ｉ [info]:  | connection_addr: [::ffff:127.0.0.1
vm-test-run-kanidm-provisioning> provision # [   11.969459] kanidmd[938]: 0660f8c3-79a8-4d1a-9831-df986c30130c INFO     ┝━ pre_validate_client_auth_info [ 15.9µs | 0.70% ]
vm-test-run-kanidm-provisioning> provision # [   11.970660] kanidmd[938]: 0660f8c3-79a8-4d1a-9831-df986c30130c INFO     │  ┕━ validate_client_auth_info_to_uat [ 3.63µs | ]
vm-test-run-kanidm-provisioning> provision # [   11.972289] kanidmd[938]: 0660f8c3-79a8-4d1a-9831-df986c30130c INFO     ┕━ auth [ 1.44ms | 81.75% ]
vm-test-run-kanidm-provisioning> provision # [   11.973637] kanidmd[938]: 0660f8c3-79a8-4d1a-9831-df986c30130c INFO        ┝━ ｉ [info]: Begin auth event | event_tag_id: }
vm-test-run-kanidm-provisioning> provision # [   11.975720] kanidmd[938]: 0660f8c3-79a8-4d1a-9831-df986c30130c INFO        ┝━ ｉ [info]: Initiating Authentication Session8
vm-test-run-kanidm-provisioning> provision # [   11.977949] kanidmd[938]: 0660f8c3-79a8-4d1a-9831-df986c30130c INFO        ┕━ ｉ [info]: Sending auth result | event_tag_i)
vm-test-run-kanidm-provisioning> provision # [   11.981682] kanidmd[938]: 909a52a9-57d3-44d6-88f3-4442add3fabd INFO     request [ 286µs | 69.60% / 100.00% ] method: POST 1
vm-test-run-kanidm-provisioning> provision # [   11.983246] kanidmd[938]: 909a52a9-57d3-44d6-88f3-4442add3fabd INFO     ┝━ ｉ [info]:  | connection_addr: [::ffff:127.0.0.1
vm-test-run-kanidm-provisioning> provision # [   11.984870] kanidmd[938]: 909a52a9-57d3-44d6-88f3-4442add3fabd INFO     ┝━ pre_validate_client_auth_info [ 15.9µs | 4.30% ]
vm-test-run-kanidm-provisioning> provision # [   11.986290] kanidmd[938]: 909a52a9-57d3-44d6-88f3-4442add3fabd INFO     │  ┕━ validate_client_auth_info_to_uat [ 3.63µs | ]
vm-test-run-kanidm-provisioning> provision # [   11.987570] kanidmd[938]: 909a52a9-57d3-44d6-88f3-4442add3fabd INFO     ┕━ auth [ 71.0µs | 24.83% ]
vm-test-run-kanidm-provisioning> provision # [   11.988589] kanidmd[938]: 909a52a9-57d3-44d6-88f3-4442add3fabd INFO        ┝━ ｉ [info]: Begin auth event | event_tag_id: }
vm-test-run-kanidm-provisioning> provision # [   11.990730] kanidmd[938]: 909a52a9-57d3-44d6-88f3-4442add3fabd INFO        ┕━ ｉ [info]: Sending auth result | event_tag_i)
vm-test-run-kanidm-provisioning> provision # [   12.000795] kanidmd[938]: f70f51e9-a40a-4ff6-998f-c852ec186f75 INFO     request [ 6.52ms | 3.13% / 100.00% ] method: POST 1
vm-test-run-kanidm-provisioning> provision # [   12.002428] kanidmd[938]: f70f51e9-a40a-4ff6-998f-c852ec186f75 INFO     ┝━ ｉ [info]:  | connection_addr: [::ffff:127.0.0.1
vm-test-run-kanidm-provisioning> provision # [   12.004131] kanidmd[938]: f70f51e9-a40a-4ff6-998f-c852ec186f75 INFO     ┝━ pre_validate_client_auth_info [ 16.2µs | 0.19% ]
vm-test-run-kanidm-provisioning> provision # [   12.005396] kanidmd[938]: f70f51e9-a40a-4ff6-998f-c852ec186f75 INFO     │  ┕━ validate_client_auth_info_to_uat [ 3.63µs | ]
vm-test-run-kanidm-provisioning> provision # [   12.006697] kanidmd[938]: f70f51e9-a40a-4ff6-998f-c852ec186f75 INFO     ┕━ auth [ 6.30ms | 96.62% ]
vm-test-run-kanidm-provisioning> provision # [   12.007752] kanidmd[938]: f70f51e9-a40a-4ff6-998f-c852ec186f75 INFO        ┝━ ｉ [info]: Begin auth event | event_tag_id: }
vm-test-run-kanidm-provisioning> provision # [   12.010478] kanidmd[938]: f70f51e9-a40a-4ff6-998f-c852ec186f75 ERROR       ┝━ 🚨 [error]: Handler::Password -> Result::Den2
vm-test-run-kanidm-provisioning> provision # [   12.012666] kanidmd[938]: f70f51e9-a40a-4ff6-998f-c852ec186f75 INFO        ┝━ ｉ [info]: Credentials denied | event_tag_idd
vm-test-run-kanidm-provisioning> provision # [   12.014554] kanidmd[938]: f70f51e9-a40a-4ff6-998f-c852ec186f75 INFO        ┕━ ｉ [info]: Sending auth result | event_tag_i)
vm-test-run-kanidm-provisioning> provision # [   12.018272] kanidmd[938]: 00000000-0000-0000-0000-000000000000 WARN     🚧 [warn]:  | audit_event: {"AuthenticationDenied"}
vm-test-run-kanidm-provisioning> provision # [   12.021245] xxrgyza4n1avfklagbg16bwir4fg9p4w-post-start[1026]: Error:
vm-test-run-kanidm-provisioning> provision # [   12.021984] xxrgyza4n1avfklagbg16bwir4fg9p4w-post-start[1026]:    0: No token found in response (incorrect password?): Obj}
vm-test-run-kanidm-provisioning> provision # [   12.024580] xxrgyza4n1avfklagbg16bwir4fg9p4w-post-start[1026]: Location:
vm-test-run-kanidm-provisioning> provision # [   12.025655] xxrgyza4n1avfklagbg16bwir4fg9p4w-post-start[1026]:    src/client.rs:131
vm-test-run-kanidm-provisioning> provision # [   12.027351] xxrgyza4n1avfklagbg16bwir4fg9p4w-post-start[1026]: Backtrace omitted. Run with RUST_BACKTRACE=1 environment va.
vm-test-run-kanidm-provisioning> provision # [   12.028845] xxrgyza4n1avfklagbg16bwir4fg9p4w-post-start[1026]: Run with RUST_BACKTRACE=full to include source snippets.
```
