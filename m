From: "RogueOneEcho" <RogueOneEcho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caesura: 0.26.0 -> 0.27.0
Date: Sun, 01 Mar 2026 12:52:28 +0000
Message-ID: <495393.c3979904998@nixpkgs.nixlore.dev>
In-Reply-To: <495393@nixpkgs.nixlore.dev>
References: <495393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495393#issuecomment-3979904998
X-GitHub-Login: RogueOneEcho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


85 tests fail with:
```
Failed to start process
  program: sox_ng
  No such file or directory (os error 2)
```
Failing tests
- `batch_command_tests::batch_command_empty_queue_succeeds`
- `batch_command_tests::batch_command_filters_by_indexer`
- `batch_command_tests::batch_command_processes_verified_when_transcode_enabled`
- `batch_command_tests::batch_command_respects_limit`
- `batch_command_tests::batch_command_skips_item_without_id`
- `batch_command_tests::batch_command_skips_verified_when_transcode_disabled`
- `batch_command_tests::batch_command_upload_dry_run_does_not_save_status`
- `batch_command_tests::batch_command_upload_saves_status`
- `batch_command_tests::batch_command_verifies_item`
- `inspect_tests::inspect_factory_320`
- `inspect_tests::inspect_factory_flac`
- `inspect_tests::inspect_factory_flac_48khz`
- `inspect_tests::inspect_factory_mixed`
- `inspect_tests::inspect_factory_v0`
- `queue_add_command_integration_tests::queue_add_command_adds_torrent_from_directory`
- `queue_add_command_integration_tests::queue_add_command_empty_directory`
- `queue_add_command_integration_tests::queue_add_command_nonexistent_path_fails`
- `queue_add_command_integration_tests::queue_add_command_skips_duplicate`
- `queue_list_command_integration_tests::queue_list_command_empty_queue`
- `queue_list_command_integration_tests::queue_list_command_lists_items`
- `queue_rm_command_integration_tests::queue_rm_command_nonexistent_hash`
- `queue_rm_command_integration_tests::queue_rm_command_removes_item`
- `spectrogram_command_tests::spectrogram_command_flac16_441`
- `spectrogram_command_tests::spectrogram_command_flac16_48`
- `spectrogram_command_tests::spectrogram_command_track_1s`
- `spectrogram_command_tests::spectrogram_command_track_30s`
- `additional_job_factory_tests::large_image_triggers_resize_job`
- `additional_job_factory_tests::large_png_converts_to_jpg`
- `additional_job_factory_tests::no_image_compression_skips_resize`
- `additional_job_factory_tests::no_png_to_jpg_preserves_png`
- `additional_job_factory_tests::small_image_is_copied_not_resized`
- `additional_job_factory_tests::text_file_is_copied_not_resized`
- `rename_tracks_tests::transcode_rename_tracks_double_digit_padding`
- `rename_tracks_tests::transcode_rename_tracks_multi_disc`
- `rename_tracks_tests::transcode_rename_tracks_multi_disc_flat_source`
- `rename_tracks_tests::transcode_rename_tracks_single_disc`
- `rename_tracks_tests::transcode_rename_tracks_vinyl_numbering`
- `torrent_file_tests::get_or_duplicate_creates_from_other_tracker`
- `torrent_file_tests::get_or_duplicate_returns_none_when_missing`
- `torrent_file_tests::get_or_duplicate_returns_path_when_exists`
- `torrent_file_tests::torrent_filename_includes_format_and_indexer`
- `torrent_file_tests::transcode_creates_only_indexed_torrent`
- `torrent_file_tests::transcode_creates_torrents_for_each_format`
- `torrent_file_tests::transcode_skips_when_other_tracker_torrent_exists`
- `torrent_file_tests::transcode_skips_when_torrent_exists`
- `transcode_command_tests::transcode_command_flac16_441`
- `transcode_command_tests::transcode_command_flac16_48`
- `transcode_command_tests::transcode_command_flac24_441`
- `transcode_command_tests::transcode_command_flac24_48`
- `transcode_command_tests::transcode_command_flac24_96`
- `upload_command_tests::upload_command_api_failure_sets_error`
- `upload_command_tests::upload_command_captures_response_ids`
- `upload_command_tests::upload_command_copies_to_content_dir`
- `upload_command_tests::upload_command_copies_to_custom_dir`
- `upload_command_tests::upload_command_copies_torrent_file`
- `upload_command_tests::upload_command_dry_run_skips_api_call`
- `upload_command_tests::upload_command_missing_torrent_fails`
- `upload_command_tests::upload_command_missing_transcode_returns_error`
- `upload_command_tests::upload_command_skip_existing_copy_succeeds`
- `upload_command_tests::upload_command_succeeds_with_valid_source`
- `verify_command_tests::verify_command_mocked`
- `copy_dir_tests::test_copy_dir`
- `source_provider_tests::get_finds_directory_when_api_path_has_bidi_characters`
- `source_provider_tests::get_finds_directory_with_exact_path`
- `source_provider_tests::get_returns_missing_directory_when_path_not_found`
- `flac_generator_tests::flac_generator_with_cover_image`
- `transcode_provider_tests::transcode_provider_320`
- `transcode_provider_tests::transcode_provider_caching`
- `transcode_provider_tests::transcode_provider_v0`
- `torrent_creator_tests::create_includes_all_files`
- `torrent_creator_tests::create_produces_valid_torrent`
- `torrent_creator_tests::create_uppercases_source`
- `torrent_creator_tests::duplicate_copies_when_source_matches`
- `torrent_creator_tests::duplicate_preserves_pieces`
- `torrent_creator_tests::duplicate_rewrites_when_source_differs`
- `torrent_reader_tests::read_source_torrent`
- `torrent_reader_tests::read_source_torrent_has_created_by`
- `torrent_reader_tests::read_source_torrent_has_files`
- `torrent_reader_tests::read_source_torrent_has_source`
- `torrent_reader_tests::read_transcode_torrent`
- `torrent_verifier_tests::verify_corrupted_content_returns_hash_check`
- `torrent_verifier_tests::verify_missing_file_returns_missing_file`
- `torrent_verifier_tests::verify_source_content_passes`
- `torrent_verifier_tests::verify_transcode_content_passes`
- `torrent_verifier_tests::verify_truncated_file_returns_hash_check`

The issue is that the sample generator used by the tests hardcodes `sox_ng`

https://github.com/RogueOneEcho/caesura/blob/v0.27.0/crates/core/src/utils/testing/samples/flac_generator.rs#L214-L216

The test suite in  v0.27.0 doesn't support  classic `sox`.

- [ ] It would be ideal if there was a nix package for `sox_ng`.

Then `caesura` v0.27.0 would work without changes.

But as `caesura` does have backwards compatibility support for `sox` I will also look at:

- [ ] amending the hard coded `sox_ng` in `FlacGenerator`.
