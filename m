From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ratspeak: init at 1.0.25
Date: Mon, 03 Aug 2026 18:01:12 +0000
Message-ID: <547494.c5169974280@nixpkgs.nixlore.dev>
In-Reply-To: <547494@nixpkgs.nixlore.dev>
References: <547494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547494#issuecomment-5169974280
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to update to 1.0.26c... but nothing works, I gave up.
```
   Compiling ashpd v0.11.1
   Compiling ratspeak-runtime v1.0.26 (/build/source/crates/ratspeak-runtime)
error[E0432]: unresolved imports `rns_runtime::destination_runtime::IdentityGatePolicy`, `rns_runtime::destination_runtime::ResourceAcceptPolicy`
  --> /build/source/crates/ratspeak-runtime/src/channel_hub.rs:38:32
   |
38 |     DestinationRuntimeOptions, IdentityGatePolicy, RegisteredDestination, ResourceAcceptPolicy,
   |                                ^^^^^^^^^^^^^^^^^^                         ^^^^^^^^^^^^^^^^^^^^ no `ResourceAcceptPolicy` in `destination_runtime`
   |                                |
   |                                no `IdentityGatePolicy` in `destination_runtime`

error[E0432]: unresolved import `lxmf_core::delivery_ratchet`
  --> /build/source/crates/ratspeak-runtime/src/lxmf.rs:16:16
   |
16 | use lxmf_core::delivery_ratchet::{DeliveryAnnounceKind, DeliveryRatchetState};
   |                ^^^^^^^^^^^^^^^^ could not find `delivery_ratchet` in `lxmf_core`

error[E0560]: struct `DestinationRuntimeOptions` has no field named `default_app_data`
    --> /build/source/crates/ratspeak-runtime/src/channel_hub.rs:6319:13
     |
6319 |             default_app_data: Some(hub_announce_app_data(&config.hub_name)),
     |             ^^^^^^^^^^^^^^^^ `DestinationRuntimeOptions` does not have this field
     |
     = note: available fields are: `proof_strategy`, `event_capacity`

error[E0560]: struct `DestinationRuntimeOptions` has no field named `identity_gate`
    --> /build/source/crates/ratspeak-runtime/src/channel_hub.rs:6320:13
     |
6320 |             identity_gate: Some(IdentityGatePolicy::new(move |_link_id, identity| {
     |             ^^^^^^^^^^^^^ `DestinationRuntimeOptions` does not have this field
     |
     = note: available fields are: `proof_strategy`, `event_capacity`

error[E0560]: struct `DestinationRuntimeOptions` has no field named `resource_accept`
    --> /build/source/crates/ratspeak-runtime/src/channel_hub.rs:6334:13
     |
6334 |             resource_accept: Some(ResourceAcceptPolicy::new(move |link_id, advertisement| {
     |             ^^^^^^^^^^^^^^^ `DestinationRuntimeOptions` does not have this field
     |
     = note: available fields are: `proof_strategy`, `event_capacity`

   Compiling matchers v0.2.0
error[E0308]: mismatched types
    --> /build/source/crates/ratspeak-runtime/src/lib.rs:1585:54
     |
1585 |                     link_mgr.set_link_packet_channel(pkt_tx);
     |                              ----------------------- ^^^^^^ expected `Sender<(Vec<u8>, [u8; 16])>`, found `UnboundedSender<(Vec<u8>, [u8; 16])>`
     |                              |
     |                              arguments to this method are incorrect
     |
     = note: expected struct `tokio::sync::mpsc::Sender<(Vec<u8>, [u8; 16])>`
                found struct `UnboundedSender<(Vec<u8>, [u8; 16])>`
note: method defined here
    --> /build/rsReticulum/crates/rns-runtime/src/link_manager.rs:3853:12
     |
3853 |     pub fn set_link_packet_channel(&mut self, tx: mpsc::Sender<(Vec<u8>, [u8; 16])>) {
     |            ^^^^^^^^^^^^^^^^^^^^^^^

error[E0308]: mismatched types
    --> /build/source/crates/ratspeak-runtime/src/lib.rs:1744:59
     |
1744 |                     lxmf_link_mgr.set_link_packet_channel(link_pkt_tx.clone());
     |                                   ----------------------- ^^^^^^^^^^^^^^^^^^^ expected `Sender<(Vec<u8>, [u8; 16])>`, found `UnboundedSender<(Vec<u8>, [u8; 16])>`
     |                                   |
     |                                   arguments to this method are incorrect
     |
     = note: expected struct `tokio::sync::mpsc::Sender<(Vec<u8>, [u8; 16])>`
                found struct `UnboundedSender<(Vec<u8>, [u8; 16])>`
note: method defined here
    --> /build/rsReticulum/crates/rns-runtime/src/link_manager.rs:3853:12
     |
3853 |     pub fn set_link_packet_channel(&mut self, tx: mpsc::Sender<(Vec<u8>, [u8; 16])>) {
     |            ^^^^^^^^^^^^^^^^^^^^^^^

   Compiling sharded-slab v0.1.7
   Compiling ratspeak v1.0.26 (/build/source/src-tauri)
   Compiling tracing-log v0.2.0
   Compiling thread_local v1.1.9
   Compiling urlencoding v2.1.3
error[E0599]: no method named `transfer_status` found for reference `&PropagationClient` in the current scope
    --> /build/source/crates/ratspeak-runtime/src/lxmf.rs:2129:34
     |
2129 |             .map(|client| client.transfer_status());
     |                                  ^^^^^^^^^^^^^^^ method not found in `&PropagationClient`

error[E0599]: no method named `state` found for reference `&PropagationClient` in the current scope
    --> /build/source/crates/ratspeak-runtime/src/lxmf.rs:2138:23
     |
2138 |                     c.state(),
     |                       ^^^^^-- help: remove the arguments
     |                       |
     |                       field, not a method

error[E0599]: no variant, associated function, or constant named `Receiving` found for enum `PropagationClientState` in the current scope
    --> /build/source/crates/ratspeak-runtime/src/lxmf.rs:2142:82
     |
2142 |                         | lxmf_core::propagation_client::PropagationClientState::Receiving
     |                                                                                  ^^^^^^^^^ variant, associated function, or constant not found in `PropagationClientState`

   Compiling nu-ansi-term v0.50.3
error[E0308]: mismatched types
    --> /build/source/crates/ratspeak-runtime/src/lxmf.rs:2860:42
     |
2860 |             ld.set_inbound_packet_sender(tx);
     |                ------------------------- ^^ expected `Sender<(Vec<u8>, [u8; 16])>`, found `UnboundedSender<(Vec<u8>, [u8; 16])>`
     |                |
     |                arguments to this method are incorrect
     |
     = note: expected struct `tokio::sync::mpsc::Sender<(Vec<u8>, [u8; 16])>`
                found struct `UnboundedSender<(Vec<u8>, [u8; 16])>`
note: method defined here
    --> /build/rsLXMF/crates/lxmf-core/src/link_delivery.rs:495:12
     |
 495 |     pub fn set_inbound_packet_sender(&mut self, tx: mpsc::Sender<(Vec<u8>, [u8; 16])>) {
     |            ^^^^^^^^^^^^^^^^^^^^^^^^^

error[E0599]: no method named `state` found for reference `&PropagationClient` in the current scope
    --> /build/source/crates/ratspeak-runtime/src/lxmf.rs:3514:23
     |
3514 |             && client.state() == lxmf_core::propagation_client::PropagationClientState::Idle
     |                       ^^^^^-- help: remove the arguments
     |                       |
     |                       field, not a method

error[E0599]: no method named `transfer_status` found for mutable reference `&mut PropagationClient` in the current scope
    --> /build/source/crates/ratspeak-runtime/src/lxmf.rs:3634:42
     |
3634 |             let transfer_status = client.transfer_status();
     |                                          ^^^^^^^^^^^^^^^ method not found in `&mut PropagationClient`

error[E0599]: no method named `acknowledge_transfer` found for mutable reference `&mut PropagationClient` in the current scope
    --> /build/source/crates/ratspeak-runtime/src/lxmf.rs:3658:24
     |
3658 |                 client.acknowledge_transfer();
     |                        ^^^^^^^^^^^^^^^^^^^^ method not found in `&mut PropagationClient`

error[E0599]: no method named `state` found for mutable reference `&mut PropagationClient` in the current scope
    --> /build/source/crates/ratspeak-runtime/src/lxmf.rs:3669:27
     |
3669 |                 && client.state() == lxmf_core::propagation_client::PropagationClientState::Idle
     |                           ^^^^^-- help: remove the arguments
     |                           |
     |                           field, not a method

   Compiling pollster v0.4.0
   Compiling tracing-subscriber v0.3.22
   Compiling tauri-plugin-single-instance v2.4.2
Some errors have detailed explanations: E0308, E0432, E0560, E0599.
For more information about an error, try `rustc --explain E0308`.
error: could not compile `ratspeak-runtime` (lib) due to 15 previous errors
warning: build failed, waiting for other jobs to finish...
       Error failed to build app: failed to build app
error: Cannot build '/nix/store/isnlxzm8chnz04gzsafrsl5vwryqqqbn-ratspeak-1.0.26c.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/x0v9m1cxv1d5ryc5dsykfms61c44j4lx-ratspeak-1.0.26c
       Last 50 log lines:
       >      |
       > 2860 |             ld.set_inbound_packet_sender(tx);
       >      |                ------------------------- ^^ expected `Sender<(Vec<u8>, [u8; 16])>`, found `UnboundedSender<(Vec<u8>, [u8; 16])>`
       >      |                |
       >      |                arguments to this method are incorrect
       >      |
       >      = note: expected struct `tokio::sync::mpsc::Sender<(Vec<u8>, [u8; 16])>`
       >                 found struct `UnboundedSender<(Vec<u8>, [u8; 16])>`
       > note: method defined here
       >     --> /build/rsLXMF/crates/lxmf-core/src/link_delivery.rs:495:12
       >      |
       >  495 |     pub fn set_inbound_packet_sender(&mut self, tx: mpsc::Sender<(Vec<u8>, [u8; 16])>) {
       >      |            ^^^^^^^^^^^^^^^^^^^^^^^^^
       >
       > error[E0599]: no method named `state` found for reference `&PropagationClient` in the current scope
       >     --> /build/source/crates/ratspeak-runtime/src/lxmf.rs:3514:23
       >      |
       > 3514 |             && client.state() == lxmf_core::propagation_client::PropagationClientState::Idle
       >      |                       ^^^^^-- help: remove the arguments
       >      |                       |
       >      |                       field, not a method
       >
       > error[E0599]: no method named `transfer_status` found for mutable reference `&mut PropagationClient` in the current scope
       >     --> /build/source/crates/ratspeak-runtime/src/lxmf.rs:3634:42
       >      |
       > 3634 |             let transfer_status = client.transfer_status();
       >      |                                          ^^^^^^^^^^^^^^^ method not found in `&mut PropagationClient`
       >
       > error[E0599]: no method named `acknowledge_transfer` found for mutable reference `&mut PropagationClient` in the current scope
       >     --> /build/source/crates/ratspeak-runtime/src/lxmf.rs:3658:24
       >      |
       > 3658 |                 client.acknowledge_transfer();
       >      |                        ^^^^^^^^^^^^^^^^^^^^ method not found in `&mut PropagationClient`
       >
       > error[E0599]: no method named `state` found for mutable reference `&mut PropagationClient` in the current scope
       >     --> /build/source/crates/ratspeak-runtime/src/lxmf.rs:3669:27
       >      |
       > 3669 |                 && client.state() == lxmf_core::propagation_client::PropagationClientState::Idle
       >      |                           ^^^^^-- help: remove the arguments
       >      |                           |
       >      |                           field, not a method
       >
       >    Compiling pollster v0.4.0
       >    Compiling tracing-subscriber v0.3.22
       >    Compiling tauri-plugin-single-instance v2.4.2
       > Some errors have detailed explanations: E0308, E0432, E0560, E0599.
       > For more information about an error, try `rustc --explain E0308`.
       > error: could not compile `ratspeak-runtime` (lib) due to 15 previous errors
       > warning: build failed, waiting for other jobs to finish...
       >        Error failed to build app: failed to build app
       For full logs, run:
         nix log /nix/store/isnlxzm8chnz04gzsafrsl5vwryqqqbn-ratspeak-1.0.26c.drv
```
