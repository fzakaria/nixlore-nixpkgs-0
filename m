From: "somasis" <somasis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdotool: fix build using upstream patch
Date: Mon, 02 Feb 2026 04:13:16 +0000
Message-ID: <485686.c3832816987@nixpkgs.nixlore.dev>
In-Reply-To: <485686@nixpkgs.nixlore.dev>
References: <485686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485686#issuecomment-3832816987
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I'm kinda confused now, because I got this to build *once*, and now I can't get it to build again with this patch! I wasn't paying close enough attention before pushing this PR. Now, it's failing to after this patch with a similar error, caused by main.rs (which is unmodified by the upstream patch used here)...

    > error: this function depends on never type fallback being `()`
    >    --> src/main.rs:553:1
    >     |
    > 553 | fn main() -> anyhow::Result<()> {
    >     | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    >     |
    >     = warning: this was previously accepted by the compiler but is being phased out; it will become a hard error in Rust 2024 and in a future release in all editions!
    >     = note: for more information, see <https://doc.rust-lang.org/edition-guide/rust-2024/never-type-fallback.html>
    >     = help: specify the types explicitly
    > note: in edition 2024, the requirement `!: ReadAll` will fail
    >    --> src/main.rs:635:20
    >     |
    > 635 |         kwin_proxy.method_call(
    >     |                    ^^^^^^^^^^^
    >     = note: `#[deny(dependency_on_unit_never_type_fallback)]` (part of `#[deny(rust_2024_compatibility)]`) on by default
    > help: use `()` annotations to avoid fallback changes
    >     |
    > 635 ~         kwin_proxy.method_call::<(), _, _, _>(
    > 636 |             "org.kde.kwin.Scripting",
    > ...
    > 686 |     // setup message receiver
    > 687 ~     let _receiver_thread = std::thread::spawn::<_, ()>(move || {
    > 688 |         let _receiver = self_conn.start_receive(
    > ...
    > 707 |     let start_time = chrono::Local::now();
    > 708 ~     script_proxy.method_call::<(), _, _, _>("org.kde.kwin.Script", "run", ())?;
    > 709 |     if context.shortcut.is_empty() {
    > 710 ~         script_proxy.method_call::<(), _, _, _>("org.kde.kwin.Script", "stop", ())?;
    >     |
    >
    > error: could not compile `kdotool` (bin "kdotool") due to 2 previous errors

edit: aha, I just forgot an additional patch. Saw <https://github.com/jinliu/kdotool/issues/37> and then followed the AUR package to see if they were using any other patches, they're using one from upstream, and now I can build it. Still no clue how I got it to build once though...
