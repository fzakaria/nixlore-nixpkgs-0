From: "getreu" <getreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpnote: 1.25.12 -> 1.25.13
Date: Tue, 29 Jul 2025 07:15:12 +0000
Message-ID: <427982.c3131021841@nixpkgs.nixlore.dev>
In-Reply-To: <427982@nixpkgs.nixlore.dev>
References: <427982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427982#issuecomment-3131021841
X-GitHub-Login: getreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the dependency `notify` fails to compile.
It turns out Tp-Note `v1.25.13` includes exactly the same dependency as the previous version `v1.25.12`:

### Version Tp-Note v1.25.13

```
tpnote v1.25.13
├── notify v8.1.0
│   ├── inotify v0.11.0
│   │   ├── bitflags v2.9.1
│   │   ├── inotify-sys v0.1.5
│   │   │   └── libc v0.2.174
│   │   └── libc v0.2.174
│   ├── libc v0.2.174
│   ├── log v0.4.27 (*)
│   ├── mio v1.0.4
│   │   ├── libc v0.2.174
│   │   └── log v0.4.27 (*)
│   ├── notify-types v2.0.0
│   └── walkdir v2.5.0
│       └── same-file v1.0.6
├── notify-debouncer-mini v0.6.0
│   ├── log v0.4.27 (*)
│   ├── notify v8.1.0 (*)
│   ├── notify-types v2.0.0
│   └── tempfile v3.20.0
│       ├── fastrand v2.3.0
│       ├── getrandom v0.3.3
│       │   ├── cfg-if v1.0.1
│       │   └── libc v0.2.174
│       ├── once_cell v1.21.3
│       └── rustix v1.0.8
│           ├── bitflags v2.9.1
│           └── linux-raw-sys v0.9.4
├── notify-rust v4.11.7
│   ├── futures-lite v2.6.0
│   │   ├── fastrand v2.3.0
│   │   ├── futures-core v0.3.31
│   │   ├── futures-io v0.3.31
│   │   ├── parking v2.2.1
│   │   └── pin-project-lite v0.2.16
│   ├── log v0.4.27 (*)
│   ├── serde v1.0.219 (*)
│   └── zbus v5.9.0
       └── zvariant v5.6.0 (*)
```

### Version Tp-Note v1.25.12

```rust
tpnote v1.25.12
├── notify v8.1.0
│   ├── inotify v0.11.0
│   │   ├── bitflags v2.9.1
│   │   ├── inotify-sys v0.1.5
│   │   │   └── libc v0.2.174
│   │   └── libc v0.2.174
│   ├── libc v0.2.174
│   ├── log v0.4.27 (*)
│   ├── mio v1.0.4
│   │   ├── libc v0.2.174
│   │   └── log v0.4.27 (*)
│   ├── notify-types v2.0.0
│   └── walkdir v2.5.0
│       └── same-file v1.0.6
├── notify-debouncer-mini v0.6.0
│   ├── log v0.4.27 (*)
│   ├── notify v8.1.0 (*)
│   ├── notify-types v2.0.0
│   └── tempfile v3.20.0
│       ├── fastrand v2.3.0
│       ├── getrandom v0.3.3
│       │   ├── cfg-if v1.0.1
│       │   └── libc v0.2.174
│       ├── once_cell v1.21.3
│       └── rustix v1.0.8
│           ├── bitflags v2.9.1
│           └── linux-raw-sys v0.9.4
├── notify-rust v4.11.7
│   ├── futures-lite v2.6.0
│   │   ├── fastrand v2.3.0
│   │   ├── futures-core v0.3.31
│   │   ├── futures-io v0.3.31
│   │   ├── parking v2.2.1](https://github.com/getreu/tp-note/releases/tag/v1.25.13)
│   │   └── pin-project-lite v0.2.16
│   ├── log v0.4.27 (*)
│   ├── serde v1.0.219 (*)
│   └── zbus v5.8.0
```



### Github CI compiles on Darwin successfully

Secondly, my CI compiles v1.25.13 successfully on Darwin: [Release v1.25.13 · getreu/tp-note](https://github.com/getreu/tp-note/releases/tag/v1.25.13)

### Approaches to troubleshooting

This seems related:

* From the build log:
  > Warning: supplying the --target x86_64-apple-macosx != x86_64-apple-darwin argument to a nix-wrapped compiler
  > may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to
  > use an un-wrapped compiler instead.
* [Contributing on Mac · starship/starship · Discussion #4836](https://github.com/starship/starship/discussions/4836)
* [build fail in macos x 10.15.7 · Issue #28 · h4llow3En/mac-notification-sys](https://github.com/h4llow3En/mac-notification-sys/issues/28)

### Conclusion

Knowing that Tp-Note compiles on Darwin for v1.25.12 and that both versions share the same dependencies, the bug is most probably related to changes in your CI workflow.
