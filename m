From: "siflfran" <siflfran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: iamb
Date: Sat, 21 Mar 2026 13:00:08 +0000
Message-ID: <501937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501937
X-GitHub-Login: siflfran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

nix build github:NixOS/nixpkgs/nixos-unstable-small#iamb

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/324509747

### Relevant log output
```console
error[E0275]: overflow evaluating the requirement `{async fn body of matrix_sdk::matrix_sdk_crypto::store::Store::get_sessions()}: std::marker::Send`
     |
     = help: consider increasing the recursion limit by adding a `#![recursion_limit = "256"]` attribute to your crate (`iamb`)
note: required because it appears within the type `impl Future<Output = Result<Option<Arc<Mutex<Vec<Session>>>>, ...>>`
    --> /build/iamb-0.0.11-vendor/source-registry-0/matrix-sdk-crypto-0.14.0/src/store/mod.rs:618:10
     |
 618 |     ) -> Result<Option<Arc<Mutex<Vec<Session>>>>> {
     |          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
note: required because it's used within this `async` fn body
    --> /build/iamb-0.0.11-vendor/source-registry-0/matrix-sdk-crypto-0.14.0/src/olm/account.rs:1292:50
     |
1292 |       ) -> Result<(SessionType, String), OlmError> {
     |  __________________________________________________^
1293 | |         let existing_sessions = store.get_sessions(&sender_key.to_base64()).await?;
1294 | |
1295 | |         match message {
...    |
1404 | |     }
     | |_____^
note: required because it's used within this `async` block
    --> /build/iamb-0.0.11-vendor/source-registry-0/matrix-sdk-crypto-0.14.0/src/olm/account.rs:1408:5
     |
1408 |     #[instrument(skip(self, store), fields(session, session_id))]
     |     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
note: required because it appears within the type `MaybeDangling<...>`
    --> library/core/src/mem/maybe_dangling.rs:76:11
note: required because it appears within the type `ManuallyDrop<...>`
    --> library/core/src/mem/manually_drop.rs:161:11
note: required because it appears within the type `Instrumented<...>`
    --> /build/iamb-0.0.11-vendor/source-registry-0/tracing-0.1.44/src/instrument.rs:266:16
     |
 266 |     pub struct Instrumented<T> {
     |                ^^^^^^^^^^^^
note: required because it's used within this `async` fn body
    --> /build/iamb-0.0.11-vendor/source-registry-0/matrix-sdk-crypto-0.14.0/src/olm/account.rs:1416:53
     |
1416 |       ) -> OlmResult<(SessionType, DecryptionResult)> {
     |  _____________________________________________________^
1417 | |         let (session, plaintext) =
1418 | |             self.decrypt_olm_message(store, sender, sender_key, message).await?;
...    |
1452 | |     }
     | |_____^
note: required because it's used within this `async` fn body
    --> /build/iamb-0.0.11-vendor/source-registry-0/matrix-sdk-crypto-0.14.0/src/olm/account.rs:1168:39
     |
1168 |       ) -> OlmResult<OlmDecryptionInfo> {
     |  _______________________________________^
1169 | |         let message_hash = OlmMessageHash::new(sender_key, ciphertext);
1170 | |
1171 | |         match self
...    |
1194 | |     }
     | |_____^
     = note: required for `Unique<impl Future<Output = Result<OlmDecryptionInfo, OlmError>>>` to implement `std::marker::Send`
note: required because it appears within the type `Box<impl Future<Output = Result<OlmDecryptionInfo, OlmError>>>`
    --> library/alloc/src/boxed.rs:234:11
note: required because it appears within the type `Pin<Box<impl Future<Output = Result<OlmDecryptionInfo, OlmError>>>>`
    --> library/core/src/pin.rs:1094:11
note: required because it's used within this `async` block
    --> /build/iamb-0.0.11-vendor/source-registry-0/matrix-sdk-crypto-0.14.0/src/olm/account.rs:1214:5
     |
1214 |     #[instrument(skip_all, fields(sender, sender_key = ?content.sender_key))]
     |     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
note: required because it appears within the type `MaybeDangling<...>`
    --> library/core/src/mem/maybe_dangling.rs:76:11
note: required because it appears within the type `ManuallyDrop<...>`
    --> library/core/src/mem/manually_drop.rs:161:11
note: required because it appears within the type `Instrumented<...>`
    --> /build/iamb-0.0.11-vendor/source-registry-0/tracing-0.1.44/src/instrument.rs:266:16
     |
 266 |     pub struct Instrumented<T> {
     |                ^^^^^^^^^^^^
note: required because it's used within this `async` fn body
    --> /build/iamb-0.0.11-vendor/source-registry-0/matrix-sdk-crypto-0.14.0/src/olm/account.rs:1221:39
     |
1221 |       ) -> OlmResult<OlmDecryptionInfo> {
     |  _______________________________________^
1222 | |         if content.recipient_key != self.static_data.identity_keys.curve25519 {
1223 | |             warn!("Olm event doesn't contain a ciphertext for our key");
...    |
1236 | |     }
     | |_____^
note: required because it's used within this `async` block
    --> /build/iamb-0.0.11-vendor/source-registry-0/matrix-sdk-crypto-0.14.0/src/olm/account.rs:1238:5
     |
1238 |     #[instrument(skip_all, fields(algorithm = ?event.content.algorithm()))]
     |     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
note: required because it appears within the type `MaybeDangling<...>`
    --> library/core/src/mem/maybe_dangling.rs:76:11
note: required because it appears within the type `ManuallyDrop<...>`
    --> library/core/src/mem/manually_drop.rs:161:11
note: required because it appears within the type `Instrumented<...>`
    --> /build/iamb-0.0.11-vendor/source-registry-0/tracing-0.1.44/src/instrument.rs:266:16
     |
 266 |     pub struct Instrumented<T> {
     |                ^^^^^^^^^^^^
note: required because it's used within this `async` fn body
    --> /build/iamb-0.0.11-vendor/source-registry-0/matrix-sdk-crypto-0.14.0/src/olm/account.rs:1244:39
     |
1244 |       ) -> OlmResult<OlmDecryptionInfo> {
     |  _______________________________________^
1245 | |         trace!("Decrypting a to-device event");
1246 | |
1247 | |         match &event.content {
...    |
1264 | |     }
     | |_____^
note: required because it's used within this `async` fn body
    --> /build/iamb-0.0.11-vendor/source-registry-0/matrix-sdk-crypto-0.14.0/src/machine/mod.rs:878:58
     |
 878 |       ) -> Result<OlmDecryptionInfo, DecryptToDeviceError> {
     |  __________________________________________________________^
 879 | |         // Decrypt the event
 880 | |         let mut decrypted = transaction
 881 | |             .account()
...    |
 892 | |         Ok(decrypted)
 893 | |     }
     | |_____^
note: required because it's used within this `async` fn body
    --> /build/iamb-0.0.11-vendor/source-registry-0/matrix-sdk-crypto-0.14.0/src/machine/mod.rs:1530:41
     |
1530 |       ) -> Option<ProcessedToDeviceEvent> {
     |  _________________________________________^
1531 | |         let decrypted = match self
1532 | |             .decrypt_to_device_event(transaction, &e, changes, decryption_settings)
1533 | |             .await
...    |
1594 | |         })
1595 | |     }
     | |_____^
note: required because it's used within this `async` block
    --> /build/iamb-0.0.11-vendor/source-registry-0/matrix-sdk-crypto-0.14.0/src/machine/mod.rs:1471:5
     |
1471 |     #[instrument(skip_all, fields(sender, event_type, message_id))]
     |     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
note: required because it appears within the type `MaybeDangling<{async block@OlmMachine::receive_to_device_event::{closure#0}::{closure#0}}>`
    --> library/core/src/mem/maybe_dangling.rs:76:11
note: required because it appears within the type `ManuallyDrop<{async block@OlmMachine::receive_to_device_event::{closure#0}::{closure#0}}>`
    --> library/core/src/mem/manually_drop.rs:161:11
note: required because it appears within the type `Instrumented<{async block@OlmMachine::receive_to_device_event::{closure#0}::{closure#0}}>`
    --> /build/iamb-0.0.11-vendor/source-registry-0/tracing-0.1.44/src/instrument.rs:266:16
     |
 266 |     pub struct Instrumented<T> {
     |                ^^^^^^^^^^^^
note: required because it's used within this `async` fn body
    --> /build/iamb-0.0.11-vendor/source-registry-0/matrix-sdk-crypto-0.14.0/src/machine/mod.rs:1478:41
     |
1478 |       ) -> Option<ProcessedToDeviceEvent> {
     |  _________________________________________^
1479 | |         Self::record_message_id(&raw_event);
1480 | |
1481 | |         let event: ToDeviceEvents = match raw_event.deserialize_as() {
...    |
1508 | |     }
     | |_____^
     = note: required for `Unique<impl futures::Future<Output = std::option::Option<ProcessedToDeviceEvent>>>` to implement `std::marker::Send`
note: required because it appears within the type `Box<impl futures::Future<Output = std::option::Option<ProcessedToDeviceEvent>>>`
    --> library/alloc/src/boxed.rs:234:11
note: required because it appears within the type `Pin<Box<impl Future<Output = Option<ProcessedToDeviceEvent>>>>`
    --> library/core/src/pin.rs:1094:11
note: required because it's used within this `async` fn body
    --> /build/iamb-0.0.11-vendor/source-registry-0/matrix-sdk-crypto-0.14.0/src/machine/mod.rs:1712:60
     |
1712 |       ) -> OlmResult<(Vec<ProcessedToDeviceEvent>, Changes)> {
     |  ____________________________________________________________^
1713 | |         // Remove verification objects that have expired or are done.
1714 | |         let mut events: Vec<ProcessedToDeviceEvent> = self
1715 | |             .inner
...    |
1771 | |         Ok((events, changes))
1772 | |     }
     | |_____^
note: required because it's used within this `async` block
    --> /build/iamb-0.0.11-vendor/source-registry-0/matrix-sdk-crypto-0.14.0/src/machine/mod.rs:1667:5
     |
1667 |     #[instrument(skip_all)]
     |     ^^^^^^^^^^^^^^^^^^^^^^^
note: required because it appears within the type `MaybeDangling<{async block@OlmMachine::receive_sync_changes::{closure#0}::{closure#0}}>`
    --> library/core/src/mem/maybe_dangling.rs:76:11
note: required because it appears within the type `ManuallyDrop<{async block@OlmMachine::receive_sync_changes::{closure#0}::{closure#0}}>`
    --> library/core/src/mem/manually_drop.rs:161:11
note: required because it appears within the type `Instrumented<{async block@OlmMachine::receive_sync_changes::{closure#0}::{closure#0}}>`
    --> /build/iamb-0.0.11-vendor/source-registry-0/tracing-0.1.44/src/instrument.rs:266:16
     |
 266 |     pub struct Instrumented<T> {
     |                ^^^^^^^^^^^^
note: required because it's used within this `async` fn body
    --> /build/iamb-0.0.11-vendor/source-registry-0/matrix-sdk-crypto-0.14.0/src/machine/mod.rs:1672:69
     |
1672 |       ) -> OlmResult<(Vec<ProcessedToDeviceEvent>, Vec<RoomKeyInfo>)> {
     |  _____________________________________________________________________^
1673 | |         let mut store_transaction = self.inner.store.transaction().await;
1674 | |
1675 | |         let (events, changes) = self
...    |
1687 | |         Ok((events, room_key_updates))
1688 | |     }
     | |_____^
note: required because it's used within this `async` fn body
    --> /build/iamb-0.0.11-vendor/source-registry-0/matrix-sdk-base-0.14.1/src/response_processors/e2ee/to_device.rs:89:21
     |
  89 |   ) -> Result<Output> {
     |  _____________________^
  90 | |     let encryption_sync_changes = EncryptionSyncChanges {
  91 | |         to_device_events,
  92 | |         changed_devices: device_lists,
...    |
 136 | |     })
 137 | | }
     | |_^
note: required because it's used within this `async` fn body
    --> /build/iamb-0.0.11-vendor/source-registry-0/matrix-sdk-base-0.14.1/src/response_processors/e2ee/to_device.rs:64:21
     |
  64 |   ) -> Result<Output> {
     |  _____________________^
  65 | |     process(
  66 | |         olm_machine,
  67 | |         response.to_device.events.clone(),
...    |
  74 | |     .await
  75 | | }
     | |_^
note: required because it's used within this `async` fn body
    --> /build/iamb-0.0.11-vendor/source-registry-0/matrix-sdk-base-0.14.1/src/client.rs:583:31
     |
 583 |       ) -> Result<SyncResponse> {
     |  _______________________________^
...    |
 819 | |         Ok(response)
 820 | |     }
     | |_____^
note: required because it's used within this `async` block
    --> /build/iamb-0.0.11-vendor/source-registry-0/matrix-sdk-base-0.14.1/src/client.rs:560:5
     |
 560 |     #[instrument(skip_all)]
     |     ^^^^^^^^^^^^^^^^^^^^^^^
note: required because it appears within the type `MaybeDangling<...>`
    --> library/core/src/mem/maybe_dangling.rs:76:11
note: required because it appears within the type `ManuallyDrop<...>`
    --> library/core/src/mem/manually_drop.rs:161:11
note: required because it appears within the type `Instrumented<...>`
    --> /build/iamb-0.0.11-vendor/source-registry-0/tracing-0.1.44/src/instrument.rs:266:16
     |
 266 |     pub struct Instrumented<T> {
     |                ^^^^^^^^^^^^
note: required because it's used within this `async` fn body
    --> /build/iamb-0.0.11-vendor/source-registry-0/matrix-sdk-base-0.14.1/src/client.rs:564:31
     |
 564 |       ) -> Result<SyncResponse> {
     |  _______________________________^
 565 | |         self.receive_sync_response_with_requested_required_states(
 566 | |             response,
 567 | |             &RequestedRequiredStates::default(),
 568 | |         )
 569 | |         .await
 570 | |     }
     | |_____^
     = note: required for `Unique<impl Future<Output = Result<SyncResponse, Error>>>` to implement `std::marker::Send`
note: required because it appears within the type `Box<impl Future<Output = Result<SyncResponse, Error>>>`
    --> library/alloc/src/boxed.rs:234:11
note: required because it appears within the type `Pin<Box<impl Future<Output = Result<SyncResponse, Error>>>>`
    --> library/core/src/pin.rs:1094:11
note: required because it's used within this `async` fn body
    --> /build/iamb-0.0.11-vendor/source-registry-0/matrix-sdk-0.14.0/src/sync.rs:153:35
     |
 153 |       ) -> Result<BaseSyncResponse> {
     |  ___________________________________^
 154 | |         let response = Box::pin(self.base_client().receive_sync_response(response)).await?;
...    |
 162 | |         Ok(response)
 163 | |     }
     | |_____^
note: required because it's used within this `async` block
    --> /build/iamb-0.0.11-vendor/source-registry-0/matrix-sdk-0.14.0/src/client/mod.rs:2364:5
     |
2364 |     #[instrument(skip(self))]
     |     ^^^^^^^^^^^^^^^^^^^^^^^^^
note: required because it appears within the type `MaybeDangling<{async block@matrix_sdk::Client::sync_once::{closure#0}::{closure#0}}>`
    --> library/core/src/mem/maybe_dangling.rs:76:11
note: required because it appears within the type `ManuallyDrop<{async block@matrix_sdk::Client::sync_once::{closure#0}::{closure#0}}>`
    --> library/core/src/mem/manually_drop.rs:161:11
note: required because it appears within the type `Instrumented<{async block@matrix_sdk::Client::sync_once::{closure#0}::{closure#0}}>`
    --> /build/iamb-0.0.11-vendor/source-registry-0/tracing-0.1.44/src/instrument.rs:266:16
     |
 266 |     pub struct Instrumented<T> {
     |                ^^^^^^^^^^^^
note: required because it's used within this `async` fn body
    --> /build/iamb-0.0.11-vendor/source-registry-0/matrix-sdk-0.14.0/src/client/mod.rs:2368:31
     |
2368 |       ) -> Result<SyncResponse> {
     |  _______________________________^
...    |
2411 | |         Ok(SyncResponse::new(next_batch, response))
2412 | |     }
     | |_____^
note: required because it's used within this `async` fn body
    --> /build/iamb-0.0.11-vendor/source-registry-0/matrix-sdk-0.14.0/src/sync.rs:316:31
     |
 316 |       ) -> Result<SyncResponse> {
     |  _______________________________^
 317 | |         let response = self.sync_once(sync_settings.clone()).await;
 318 | |
 319 | |         match response {
...    |
 329 | |     }
     | |_____^
note: required because it appears within the type `MaybeDangling<impl futures::Future<Output = Result<SyncResponse, matrix_sdk::Error>>>`
    --> library/core/src/mem/maybe_dangling.rs:76:11
note: required because it appears within the type `ManuallyDrop<impl futures::Future<Output = Result<SyncResponse, matrix_sdk::Error>>>`
    --> library/core/src/mem/manually_drop.rs:161:11
note: required because it appears within the type `Instrumented<impl futures::Future<Output = Result<SyncResponse, matrix_sdk::Error>>>`
    --> /build/iamb-0.0.11-vendor/source-registry-0/tracing-0.1.44/src/instrument.rs:266:16
     |
 266 |     pub struct Instrumented<T> {
     |                ^^^^^^^^^^^^
note: required because it's used within this `async` block
    --> /build/iamb-0.0.11-vendor/source-registry-0/async-stream-0.3.6/src/lib.rs:193:9
     |
 193 |           $crate::__private::stream_inner!(($crate) $($tt)*)
     |           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
     |
    ::: /build/iamb-0.0.11-vendor/source-registry-0/matrix-sdk-0.14.0/src/client/mod.rs:2688:9
     |
2688 | /         async_stream::stream!({
2689 | |             loop {
2690 | |                 trace!("Syncing");
...    |
2709 | |         })
     | |__________- in this macro invocation
note: required because it appears within the type `AsyncStream<Result<SyncResponse, Error>, ...>`
    --> /build/iamb-0.0.11-vendor/source-registry-0/async-stream-0.3.6/src/async_stream.rs:12:16
     |
  12 |     pub struct AsyncStream<T, U> {
     |                ^^^^^^^^^^^
note: required because it appears within the type `impl Stream<Item = Result<SyncResponse, matrix_sdk::Error>> + '_`
    --> /build/iamb-0.0.11-vendor/source-registry-0/matrix-sdk-0.14.0/src/client/mod.rs:2681:10
     |
2681 |     ) -> impl Stream<Item = Result<SyncResponse>> + '_ {
     |          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
     = note: required for `Unique<impl Stream<Item = Result<SyncResponse, matrix_sdk::Error>> + '_>` to implement `std::marker::Send`
note: required because it appears within the type `Box<impl Stream<Item = Result<SyncResponse, matrix_sdk::Error>> + '_>`
    --> library/alloc/src/boxed.rs:234:11
note: required because it appears within the type `std::pin::Pin<Box<impl Stream<Item = Result<SyncResponse, matrix_sdk::Error>> + '_>>`
    --> library/core/src/pin.rs:1094:11
note: required because it's used within this `async` block
    --> /build/iamb-0.0.11-vendor/source-registry-0/matrix-sdk-0.14.0/src/client/mod.rs:2612:5
     |
2612 |     #[instrument(skip(self, callback))]
     |     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
note: required because it appears within the type `MaybeDangling<...>`
    --> library/core/src/mem/maybe_dangling.rs:76:11
note: required because it appears within the type `ManuallyDrop<...>`
    --> library/core/src/mem/manually_drop.rs:161:11
note: required because it appears within the type `Instrumented<...>`
    --> /build/iamb-0.0.11-vendor/source-registry-0/tracing-0.1.44/src/instrument.rs:266:16
     |
 266 |     pub struct Instrumented<T> {
     |                ^^^^^^^^^^^^
note: required because it's used within this `async` fn body
    --> /build/iamb-0.0.11-vendor/source-registry-0/matrix-sdk-0.14.0/src/client/mod.rs:2620:5
     |
2620 | /     {
2621 | |         let mut sync_stream = Box::pin(self.sync_stream(sync_settings).await);
2622 | |
2623 | |         while let Some(result) = sync_stream.next().await {
...    |
2632 | |         Ok(())
2633 | |     }
     | |_____^
note: required because it's used within this `async` block
    --> /build/iamb-0.0.11-vendor/source-registry-0/matrix-sdk-0.14.0/src/client/mod.rs:2532:5
     |
2532 |     #[instrument(skip_all)]
     |     ^^^^^^^^^^^^^^^^^^^^^^^
note: required because it appears within the type `MaybeDangling<...>`
    --> library/core/src/mem/maybe_dangling.rs:76:11
note: required because it appears within the type `ManuallyDrop<...>`
    --> library/core/src/mem/manually_drop.rs:161:11
note: required because it appears within the type `Instrumented<...>`
    --> /build/iamb-0.0.11-vendor/source-registry-0/tracing-0.1.44/src/instrument.rs:266:16
     |
 266 |     pub struct Instrumented<T> {
     |                ^^^^^^^^^^^^
note: required because it's used within this `async` fn body
    --> /build/iamb-0.0.11-vendor/source-registry-0/matrix-sdk-0.14.0/src/client/mod.rs:2540:5
     |
2540 | /     {
2541 | |         self.sync_with_result_callback(sync_settings, |result| async {
2542 | |             Ok(callback(result?).await)
2543 | |         })
2544 | |         .await
2545 | |     }
     | |_____^
note: required because it's used within this `async` fn body
    --> /build/iamb-0.0.11-vendor/source-registry-0/matrix-sdk-0.14.0/src/client/mod.rs:2472:95
     |
2472 |       pub async fn sync(&self, sync_settings: crate::config::SyncSettings) -> Result<(), Error> {
     |  _______________________________________________________________________________________________^
2473 | |         self.sync_with_callback(sync_settings, |_| async { LoopCtrl::Continue }).await
2474 | |     }
     | |_____^
note: required because it's used within this `async` block
    --> src/worker.rs:1321:41
     |
1321 |         self.sync_handle = tokio::spawn(async move {
     |                                         ^^^^^^^^^^
     = note: the full name for the type has been written to '/build/source/target/x86_64-unknown-linux-gnu/release/deps/iamb-f532006bc78fed48.long-type-13969280382681192133.txt'
     = note: consider using `--verbose` to print the full type name to the console
     = note: this error originates in the attribute macro `instrument` (in Nightly builds, run with -Z macro-backtrace for more info)

For more information about this error, try `rustc --explain E0275`.
warning: iamb@0.0.11: no suitable 'git' command found!
warning: iamb@0.0.11: VERGEN_GIT_SHA set to default
error: could not compile `iamb` (bin "iamb") due to 1 previous error
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.9, NixOS, 26.05 (Yarara), 26.05.20260320.c396154`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.1`
 - channels(…): `"home-manager, nixgl, nixpkgs"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/vyz9l5xa4i4nj0j3ibx38llrqm70y2iq-nixpkgs/nixpkgs`

### Notify maintainers

@meain

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/501937
