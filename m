From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] matrix-continuwuity: 0.5.0-rc.8 -> 0.5.0-rc.8.1
Date: Tue, 25 Nov 2025 01:52:36 +0000
Message-ID: <464646.r3502936523@nixpkgs.nixlore.dev>
In-Reply-To: <464646@nixpkgs.nixlore.dev>
References: <464646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464646#pullrequestreview-3502936523
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why it's failing here but not in master 🤔

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464646`
Commit: [`b285a8a9950fa76b50e5245b7a38b97d0cee3576`](https://github.com/NixOS/nixpkgs/commit/b285a8a9950fa76b50e5245b7a38b97d0cee3576) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b285a8a9950fa76b50e5245b7a38b97d0cee3576..pull/464646/head))
Merge: [`8733b668d38f3d0b2cd1fb051e31927e5651f48d`](https://github.com/NixOS/nixpkgs/commit/8733b668d38f3d0b2cd1fb051e31927e5651f48d)

Logs: https://github.com/diogotcorreia/nixpkgs-review-gha/actions/runs/19654980856

---
### `x86_64-linux`

  :x: 1 package failed to build:

- matrix-continuwuity

---

Error logs: `x86_64-linux`

matrix-continuwuity
<pre>   Compiling tower-http v0.6.6
   Compiling sd-notify v0.4.5
   Compiling askama v0.14.0
   Compiling conduwuit_api v0.5.0-rc.8.1 (/build/source/src/api)
   Compiling conduwuit_web v0.5.0-rc.8.1 (/build/source/src/web)
error[E0716]: temporary value dropped while borrowed
   --&gt; src/api/client/room/upgrade.rs:103:9
    |
100 |     let replacement_room: Option&lt;&amp;RoomId&gt; = if room_features.room_ids_as_hashes {
    |         ---------------- borrow later stored here
...
103 |         Some(&amp;RoomId::new(services.globals.server_name()))
    |               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^- temporary value is freed at the end of this statement
    |               |
    |               creates a temporary value which is freed while still in use
    |
    = note: consider using a `let` binding to create a longer lived value

For more information about this error, try `rustc --explain E0716`.
error: could not compile `conduwuit_api` (lib) due to 1 previous error</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- matrix-continuwuity

---

Error logs: `aarch64-linux`

matrix-continuwuity
<pre>   Compiling sd-notify v0.4.5
   Compiling askama v0.14.0
   Compiling conduwuit_api v0.5.0-rc.8.1 (/build/source/src/api)
   Compiling conduwuit_web v0.5.0-rc.8.1 (/build/source/src/web)
error[E0716]: temporary value dropped while borrowed
   --&gt; src/api/client/room/upgrade.rs:103:9
    |
100 |     let replacement_room: Option&lt;&amp;RoomId&gt; = if room_features.room_ids_as_hashes {
    |         ---------------- borrow later stored here
...
103 |         Some(&amp;RoomId::new(services.globals.server_name()))
    |               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^- temporary value is freed at the end of this statement
    |               |
    |               creates a temporary value which is freed while still in use
    |
    = note: consider using a `let` binding to create a longer lived value

For more information about this error, try `rustc --explain E0716`.
error: could not compile `conduwuit_api` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- matrix-continuwuity

---

Error logs: `x86_64-darwin`

matrix-continuwuity
<pre>   Compiling axum-server-dual-protocol v0.7.0
   Compiling tower-http v0.6.6
   Compiling conduwuit_api v0.5.0-rc.8.1 (/nix/build/nix-16075-3939772403/source/src/api)
   Compiling conduwuit_web v0.5.0-rc.8.1 (/nix/build/nix-16075-3939772403/source/src/web)
error[E0716]: temporary value dropped while borrowed
   --&gt; src/api/client/room/upgrade.rs:103:9
    |
100 |     let replacement_room: Option&lt;&amp;RoomId&gt; = if room_features.room_ids_as_hashes {
    |         ---------------- borrow later stored here
...
103 |         Some(&amp;RoomId::new(services.globals.server_name()))
    |               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^- temporary value is freed at the end of this statement
    |               |
    |               creates a temporary value which is freed while still in use
    |
    = note: consider using a `let` binding to create a longer lived value

For more information about this error, try `rustc --explain E0716`.
error: could not compile `conduwuit_api` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- matrix-continuwuity

---

Error logs: `aarch64-darwin`

matrix-continuwuity
<pre>   Compiling axum-server-dual-protocol v0.7.0
   Compiling tower-http v0.6.6
   Compiling conduwuit_api v0.5.0-rc.8.1 (/nix/build/nix-14676-581755324/source/src/api)
   Compiling conduwuit_web v0.5.0-rc.8.1 (/nix/build/nix-14676-581755324/source/src/web)
error[E0716]: temporary value dropped while borrowed
   --&gt; src/api/client/room/upgrade.rs:103:9
    |
100 |     let replacement_room: Option&lt;&amp;RoomId&gt; = if room_features.room_ids_as_hashes {
    |         ---------------- borrow later stored here
...
103 |         Some(&amp;RoomId::new(services.globals.server_name()))
    |               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^- temporary value is freed at the end of this statement
    |               |
    |               creates a temporary value which is freed while still in use
    |
    = note: consider using a `let` binding to create a longer lived value

For more information about this error, try `rustc --explain E0716`.
error: could not compile `conduwuit_api` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>
