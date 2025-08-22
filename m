From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm_1_7: 1.7.1 -> 1.7.3
Date: Fri, 22 Aug 2025 13:33:51 +0000
Message-ID: <434044.c3214403521@nixpkgs.nixlore.dev>
In-Reply-To: <434044@nixpkgs.nixlore.dev>
References: <434044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434044#issuecomment-3214403521
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.7.3 fixed the upstream issue for the kanidm test. 

The provisioning test is still broken. I won't be troubleshooting this further though, so am expecting someone else to do so if they want this fixed.

```
m-test-run-kanidm-provisioning> provision # [    8.594045] 4481mvcr1am8rpr8i685ns1g8rby4x1j-post-start[1009]: 📜 Using config file: "/nix/store/7f3s27s2sl0v50ayrfcnz3jn6b68kf8z-server.toml"
vm-test-run-kanidm-provisioning> provision # [    8.596048] 4481mvcr1am8rpr8i685ns1g8rby4x1j-post-start[1009]: Ignoring env var KANIDM_RECOVER_ACCOUNT_PASSWORD
vm-test-run-kanidm-provisioning> provision # [    8.597543] kanidmd[932]: 00000000-0000-0000-0000-000000000000 INFO     ｉ [info]: Allowing admin socket access | pid: Some(1009)
vm-test-run-kanidm-provisioning> provision # [    8.609249] kanidmd[932]: 1ace6448-be3b-490f-a3b4-71d49e3d7724 INFO     handle_admin_client_request [ 10.1ms | 5.51% / 100.00% ]
vm-test-run-kanidm-provisioning> provision # [    8.610608] kanidmd[932]: 1ace6448-be3b-490f-a3b4-71d49e3d7724 INFO     ┝━ handle_admin_recover_account [ 9.51ms | 94.49% ] name: "idm_admin"
vm-test-run-kanidm-provisioning> provision # [    8.612048] kanidmd[932]: 1ace6448-be3b-490f-a3b4-71d49e3d7724 ERROR    │  ┝━ 🚨 [error]: Ava len > 1 on single value attribute! | event_tag_id: 1
vm-test-run-kanidm-provisioning> provision # [    8.613501] kanidmd[932]: 1ace6448-be3b-490f-a3b4-71d49e3d7724 ERROR    │  ┝━ 🚨 [error]: Schema Violation in validation of modify_pre_apply InvalidAttributeSyntax("account_valid_from") | event_tag_id: 1
vm-test-run-kanidm-provisioning> provision # [    8.615549] kanidmd[932]: 1ace6448-be3b-490f-a3b4-71d49e3d7724 ERROR    │  ┕━ 🚨 [error]:  | err: SchemaViolation(InvalidAttributeSyntax("account_valid_from"))
vm-test-run-kanidm-provisioning> provision # [    8.617372] kanidmd[932]: 1ace6448-be3b-490f-a3b4-71d49e3d7724 ERROR    ┕━ 🚨 [error]: error during recover-account | err: SchemaViolation(InvalidAttributeSyntax("account_valid_from"))
vm-test-run-kanidm-provisioning> provision # [    8.620133] 4481mvcr1am8rpr8i685ns1g8rby4x1j-post-start[1009]: Logging pipeline completed shutdown
vm-test-run-kanidm-provisioning> provision # [    8.629423] 4481mvcr1am8rpr8i685ns1g8rby4x1j-post-start[1013]: 📜 Using config file: "/nix/store/7f3s27s2sl0v50ayrfcnz3jn6b68kf8z-server.toml"
vm-test-run-kanidm-provisioning> provision # [    8.631116] 4481mvcr1am8rpr8i685ns1g8rby4x1j-post-start[1013]: Ignoring env var KANIDM_RECOVER_ACCOUNT_PASSWORD
vm-test-run-kanidm-provisioning> provision # [    8.632853] kanidmd[932]: 00000000-0000-0000-0000-000000000000 INFO     ｉ [info]: Allowing admin socket access | pid: Some(1013)
vm-test-run-kanidm-provisioning> provision # [    8.648245] kanidmd[932]: c99f38c0-fddc-4684-af9f-1bb7b0a8299f INFO     handle_admin_client_request [ 13.9ms | 0.16% / 100.00% ]
vm-test-run-kanidm-provisioning> provision # [    8.649593] kanidmd[932]: c99f38c0-fddc-4684-af9f-1bb7b0a8299f INFO     ┕━ handle_admin_recover_account [ 13.9ms | 99.84% ] name: "admin"
vm-test-run-kanidm-provisioning> provision # [    8.651468] 4481mvcr1am8rpr8i685ns1g8rby4x1j-post-start[1013]: Logging pipeline completed shutdown
vm-test-run-kanidm-provisioning> provision # [    8.706191] kanidmd[932]: 6cc3275e-fde3-48e4-9027-b527825ca44b INFO     request [ 1.91ms | 11.66% / 100.00% ] method: POST | uri: /v1/auth | version: HTTP/1.1
vm-test-run-kanidm-provisioning> provision # [    8.707754] kanidmd[932]: 6cc3275e-fde3-48e4-9027-b527825ca44b INFO     ┝━ ｉ [info]:  | connection_addr: [::ffff:127.0.0.1]:59148 | client_ip_addr: ::ffff:127.0.0.1
vm-test-run-kanidm-provisioning> provision # [    8.709276] kanidmd[932]: 6cc3275e-fde3-48e4-9027-b527825ca44b INFO     ┝━ pre_validate_client_auth_info [ 15.4µs | 0.64% / 0.80% ]
vm-test-run-kanidm-provisioning> provision # [    8.710517] kanidmd[932]: 6cc3275e-fde3-48e4-9027-b527825ca44b INFO     │  ┕━ validate_client_auth_info_to_uat [ 3.07µs | 0.16% ]
vm-test-run-kanidm-provisioning> provision # [    8.711782] kanidmd[932]: 6cc3275e-fde3-48e4-9027-b527825ca44b INFO     ┕━ auth [ 1.67ms | 87.54% ]
vm-test-run-kanidm-provisioning> provision # [    8.712829] kanidmd[932]: 6cc3275e-fde3-48e4-9027-b527825ca44b INFO        ┝━ ｉ [info]: Begin auth event | event_tag_id: 10 | sessionid: None | req: AuthRequest { step: Init("idm_admin") }
vm-test-run-kanidm-provisioning> provision # [    8.714879] kanidmd[932]: 6cc3275e-fde3-48e4-9027-b527825ca44b INFO        ┝━ ｉ [info]: Initiating Authentication Session | event_tag_id: 10 | username: idm_admin | issue: Token | privileged: false | uuid: 00000000-0000-0000-0000-000000000018
vm-test-run-kanidm-provisioning> provision # [    8.717293] kanidmd[932]: 6cc3275e-fde3-48e4-9027-b527825ca44b INFO        ┕━ ｉ [info]: Sending auth result | event_tag_id: 10 | res: Ok(AuthResult { sessionid: 00000000-68a8-7187-05cc-33a626f26f44, state: AuthState::Choose([Password]) })
vm-test-run-kanidm-provisioning> provision # [    8.720344] kanidmd[932]: 52966062-6ac0-413b-a644-db61f2b062ca INFO     request [ 330µs | 74.01% / 100.00% ] method: POST | uri: /v1/auth | version: HTTP/1.1
vm-test-run-kanidm-provisioning> provision # [    8.722055] kanidmd[932]: 52966062-6ac0-413b-a644-db61f2b062ca INFO     ┝━ ｉ [info]:  | connection_addr: [::ffff:127.0.0.1]:59148 | client_ip_addr: ::ffff:127.0.0.1
vm-test-run-kanidm-provisioning> provision # [    8.723606] kanidmd[932]: 52966062-6ac0-413b-a644-db61f2b062ca INFO     ┝━ pre_validate_client_auth_info [ 15.1µs | 3.47% / 4.57% ]
vm-test-run-kanidm-provisioning> provision # [    8.724886] kanidmd[932]: 52966062-6ac0-413b-a644-db61f2b062ca INFO     │  ┕━ validate_client_auth_info_to_uat [ 3.63µs | 1.10% ]
vm-test-run-kanidm-provisioning> provision # [    8.726144] kanidmd[932]: 52966062-6ac0-413b-a644-db61f2b062ca INFO     ┕━ auth [ 70.7µs | 21.42% ]
vm-test-run-kanidm-provisioning> provision # [    8.727151] kanidmd[932]: 52966062-6ac0-413b-a644-db61f2b062ca INFO        ┝━ ｉ [info]: Begin auth event | event_tag_id: 10 | sessionid: Some(00000000-68a8-7187-05cc-33a626f26f44) | req: AuthRequest { step: Begin(Password) }
vm-test-run-kanidm-provisioning> provision # [    8.729209] kanidmd[932]: 52966062-6ac0-413b-a644-db61f2b062ca INFO        ┕━ ｉ [info]: Sending auth result | event_tag_id: 10 | res: Ok(AuthResult { sessionid: 00000000-68a8-7187-05cc-33a626f26f44, state: AuthState::Continue([Password]) })
vm-test-run-kanidm-provisioning> provision # [    8.738702] kanidmd[932]: f5c90e1b-c2db-402d-9a01-22e526c8114c INFO     request [ 6.69ms | 2.63% / 100.00% ] method: POST | uri: /v1/auth | version: HTTP/1.1
vm-test-run-kanidm-provisioning> provision # [    8.740336] kanidmd[932]: f5c90e1b-c2db-402d-9a01-22e526c8114c INFO     ┝━ ｉ [info]:  | connection_addr: [::ffff:127.0.0.1]:59148 | client_ip_addr: ::ffff:127.0.0.1
vm-test-run-kanidm-provisioning> provision # [    8.742000] kanidmd[932]: f5c90e1b-c2db-402d-9a01-22e526c8114c INFO     ┝━ pre_validate_client_auth_info [ 14.0µs | 0.16% / 0.21% ]
vm-test-run-kanidm-provisioning> provision # [    8.743304] kanidmd[932]: f5c90e1b-c2db-402d-9a01-22e526c8114c INFO     │  ┕━ validate_client_auth_info_to_uat [ 3.35µs | 0.05% ]
vm-test-run-kanidm-provisioning> provision # [    8.744579] kanidmd[932]: f5c90e1b-c2db-402d-9a01-22e526c8114c INFO     ┕━ auth [ 6.50ms | 97.16% ]
vm-test-run-kanidm-provisioning> provision # [    8.745584] kanidmd[932]: f5c90e1b-c2db-402d-9a01-22e526c8114c INFO        ┝━ ｉ [info]: Begin auth event | event_tag_id: 10 | sessionid: Some(00000000-68a8-7187-05cc-33a626f26f44) | req: AuthRequest { step: Cred(Password(_)) }
vm-test-run-kanidm-provisioning> provision # [    8.747641] kanidmd[932]: f5c90e1b-c2db-402d-9a01-22e526c8114c ERROR       ┝━ 🚨 [error]: Handler::Password -> Result::Denied - incorrect password | event_tag_id: 12
vm-test-run-kanidm-provisioning> provision # [    8.749199] kanidmd[932]: f5c90e1b-c2db-402d-9a01-22e526c8114c INFO        ┝━ ｉ [info]: Credentials denied | event_tag_id: 10 | reason: incorrect password
vm-test-run-kanidm-provisioning> provision # [    8.750803] kanidmd[932]: f5c90e1b-c2db-402d-9a01-22e526c8114c INFO        ┕━ ｉ [info]: Sending auth result | event_tag_id: 10 | res: Ok(AuthResult { sessionid: 00000000-68a8-7187-05cc-33a626f26f44, state: AuthState::Denied("incorrect password") })
vm-test-run-kanidm-provisioning> provision # [    8.753208] kanidmd[932]: 00000000-0000-0000-0000-000000000000 WARN     🚧 [warn]:  | audit_event: {"AuthenticationDenied":{"source":{"Https":"::ffff:127.0.0.1"},"uuid":"00000000-0000-0000-0000-000000000018","spn":"idm_admin@acme.test","time":1755869575}}
vm-test-run-kanidm-provisioning> provision # [    8.756170] 4481mvcr1am8rpr8i685ns1g8rby4x1j-post-start[1015]: Error:
vm-test-run-kanidm-provisioning> provision # [    8.756885] 4481mvcr1am8rpr8i685ns1g8rby4x1j-post-start[1015]:    0: No token found in response (incorrect password?): Object {"sessionid": String("00000000-68a8-7187-05cc-33a626f26f44"), "state": Object {"denied": String("incorrect password")}}
vm-test-run-kanidm-provisioning> provision # [    8.759379] 4481mvcr1am8rpr8i685ns1g8rby4x1j-post-start[1015]: Location:
vm-test-run-kanidm-provisioning> provision # [    8.760194] 4481mvcr1am8rpr8i685ns1g8rby4x1j-post-start[1015]:    src/client.rs:131
vm-test-run-kanidm-provisioning> provision # [    8.761712] 4481mvcr1am8rpr8i685ns1g8rby4x1j-post-start[1015]: Backtrace omitted. Run with RUST_BACKTRACE=1 environment variable to display it.
vm-test-run-kanidm-provisioning> provision # [    8.763402] 4481mvcr1am8rpr8i685ns1g8rby4x1j-post-start[1015]: Run with RUST_BACKTRACE=full to include source snippets.
```
