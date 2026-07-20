From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kftray: init at 0.27.30
Date: Mon, 20 Jul 2026 17:12:14 +0000
Message-ID: <450805.rc3616114988@nixpkgs.nixlore.dev>
In-Reply-To: <450805.patch.2fd23d1cacb7@nixpkgs.nixlore.dev>
References: <450805@nixpkgs.nixlore.dev> <450805.patch.2fd23d1cacb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450805#discussion_r3616114988
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kf/kftray/package.nix b/pkgs/by-name/kf/kftray/package.nix
> @@ -0,0 +1,169 @@
> [...]
> +
> +    nativeCheckInputs = [
> +      cargo-nextest
> +    ];
> +
> +    # The below is equivalent to running the mise test:back task. The mise
> +    # test:server task is skipped since it requires docker.
> +    checkPhase = ''

I'm seeing some test failures:

```
     Summary [   1.506s] 771 tests run: 749 passed, 22 failed, 0 skipped
  TRY 2 FAIL [   0.107s] kftray-tauri commands::github::tests::test_import_configs_from_github
  TRY 2 FAIL [   0.093s] kftray-tauri commands::httplogs::tests::test_is_editor_available
  TRY 2 FAIL [   0.101s] kftray-tauri::bin/kftray-tauri commands::github::tests::test_import_configs_from_github
  TRY 2 FAIL [   0.099s] kftray-tauri::bin/kftray-tauri commands::httplogs::tests::test_is_editor_available
  TRY 2 FAIL [   0.060s] kftui tests::test_snapshots::tests::test_different_active_components
  TRY 2 FAIL [   0.060s] kftui tests::test_snapshots::tests::test_draw_ui_about_popup
  TRY 2 FAIL [   0.062s] kftui tests::test_snapshots::tests::test_draw_ui_confirmation_popup
  TRY 2 FAIL [   0.059s] kftui tests::test_snapshots::tests::test_draw_ui_context_selection
  TRY 2 FAIL [   0.064s] kftui tests::test_snapshots::tests::test_draw_ui_delete_confirmation
  TRY 2 FAIL [   0.059s] kftui tests::test_snapshots::tests::test_draw_ui_error_popup
  TRY 2 FAIL [   0.058s] kftui tests::test_snapshots::tests::test_draw_ui_export_file_explorer
  TRY 2 FAIL [   0.058s] kftui tests::test_snapshots::tests::test_draw_ui_help_popup
  TRY 2 FAIL [   0.063s] kftui tests::test_snapshots::tests::test_draw_ui_import_file_explorer
  TRY 2 FAIL [   0.058s] kftui tests::test_snapshots::tests::test_draw_ui_input_prompt
  TRY 2 FAIL [   0.054s] kftui tests::test_snapshots::tests::test_draw_ui_normal
  TRY 2 FAIL [   0.042s] kftui tests::test_snapshots::tests::test_individual_components
  TRY 2 FAIL [   0.038s] kftui tests::test_snapshots::tests::test_popups
  TRY 2 FAIL [   0.048s] kftui tests::test_snapshots::tests::test_tables
  TRY 2 FAIL [   0.061s] kftui tui::app::tests::test_draw_ui_initial_state
  TRY 2 FAIL [   0.060s] kftui tui::app::tests::test_draw_ui_with_data
  TRY 2 FAIL [   0.060s] kftui::bin/kftui tui::app::tests::test_draw_ui_initial_state
  TRY 2 FAIL [   0.065s] kftui::bin/kftui tui::app::tests::test_draw_ui_with_data
     Running [ 00:00:01]  771/771: 1 running, 748 passed, 22 failed, 0 skipped     
             [ 00:00:00] kftui tests::test_ui::tests::test_render_legend
```
