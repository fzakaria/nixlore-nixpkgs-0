From: "potoo0" <potoo0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mihomo-tui: init at 0.6.0
Date: Mon, 02 Nov 2026 11:28:25 +0000
Message-ID: <547113.c6576003974@nixpkgs.nixlore.dev>
In-Reply-To: <547113@nixpkgs.nixlore.dev>
References: <547113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547113#issuecomment-6576003974
X-GitHub-Login: potoo0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello! It seems that some tests can't getting passed in the sandbox (were they introduced in the new version?):
> 
> ```
> test widgets::shortcut::tests::shortcut_macro_testcases ... ok
> test widgets::shortcut::tests::shortcuts_full_width_adds_pad_width_per_shortcut ... ok
> test config::runtime::tests::save_writes_runtime_file ... ok
> 
> failures:
> 
> ---- api::stream::reconnecting_stream_tests::create_stream_reconnects_after_abrupt_disconnect stdout ----
> 2026-11-02T06:49:54.740169Z  WARN rustls_platform_verifier::verification::others: Error loading CA root certificate: failed to read PEM from file: No such file or directory (os error 2) at '/no-cert-file.crt'
> 
> thread 'api::stream::reconnecting_stream_tests::create_stream_reconnects_after_abrupt_disconnect' (7539) panicked at src/api/test_support.rs:10:23:
> called `Result::unwrap()` on an `Err` value: Fail to build client
> 
> Caused by:
>     0: builder error
>     1: unexpected error: No CA certificates were loaded from the system
> ```

Fixed! Thanks for the report. The new dependency needs cacert, so I added it to `nativeCheckInputs`. The failing test now passes.

@yueyinqiu
