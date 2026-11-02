From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libtorrent-rasterbar: 2_0_x -> 2_1_x
Date: Mon, 02 Nov 2026 19:26:55 +0000
Message-ID: <560248.c6586407915@nixpkgs.nixlore.dev>
In-Reply-To: <560248@nixpkgs.nixlore.dev>
References: <560248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560248#issuecomment-6586407915
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560248`
Commit: `e95259b1bdce87eb545865301ff67b9988bc707d`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- vlc-bittorrent
- tribler

  ✅ 10 packages built:

- btfs
- deluge (deluge-gtk)
- libtorrent-rasterbar (libtorrent-rasterbar-2_1_x, python314Packages.libtorrent-rasterbar)
- deluged
- libtorrent-rasterbar-2_0_x
- python313Packages.libtorrent-rasterbar
- qbittorrent
- qbittorrent-nox
- qbittorrent-enhanced-nox
- qbittorrent-enhanced

---

vlc-bittorrent
<pre>/nix/store/v8f76rf7syn021sjx9f2q3mgq64k0k75-libtorrent-rasterbar-2.1.2-dev/include/libtorrent/kademlia/dht_storage.hpp:124:27: error: &#x27;string_view&#x27; has not been declared
  124 |                         , string_view name, bool seed) = 0;
      |                           ^~~~~~~~~~~
In file included from /nix/store/v8f76rf7syn021sjx9f2q3mgq64k0k75-libtorrent-rasterbar-2.1.2-dev/include/libtorrent/session_handle.hpp:43:
/nix/store/v8f76rf7syn021sjx9f2q3mgq64k0k75-libtorrent-rasterbar-2.1.2-dev/include/libtorrent/extensions.hpp:225:45: error: &#x27;string_view&#x27; has not been declared
  225 |                 virtual bool on_dht_request(string_view /* query */
      |                                             ^~~~~~~~~~~
/nix/store/v8f76rf7syn021sjx9f2q3mgq64k0k75-libtorrent-rasterbar-2.1.2-dev/include/libtorrent/extensions.hpp:374:25: error: &#x27;string_view&#x27; does not name a type
  374 |                 virtual string_view type() const { return {}; }
      |                         ^~~~~~~~~~~
In file included from /nix/store/v8f76rf7syn021sjx9f2q3mgq64k0k75-libtorrent-rasterbar-2.1.2-dev/include/libtorrent/session_params.hpp:23,
                 from /nix/store/v8f76rf7syn021sjx9f2q3mgq64k0k75-libtorrent-rasterbar-2.1.2-dev/include/libtorrent/session.hpp:22:
/nix/store/v8f76rf7syn021sjx9f2q3mgq64k0k75-libtorrent-rasterbar-2.1.2-dev/include/libtorrent/kademlia/dht_state.hpp:56:81: error: &#x27;string_view&#x27; has not been declared
   56 |         TORRENT_EXTRA_EXPORT node_ids_t extract_node_ids(bdecode_node const&amp; e, string_view key);
      |                                                                                 ^~~~~~~~~~~
make[2]: *** [Makefile:537: libaccess_bittorrent_plugin_la-metadata.lo] Error 1
make[2]: Leaving directory &#x27;/build/source/src&#x27;
make[1]: *** [Makefile:399: all] Error 2
make[1]: Leaving directory &#x27;/build/source/src&#x27;
make: *** [Makefile:410: all-recursive] Error 1</pre>

tribler
<pre>FAILED src/tribler/test_unit/core/libtorrent/download_manager/test_download_manager.py::TestDownloadManager::test_update_trackers - AttributeError: type object &#x27;category_t&#x27; has no attribute &#x27;debug_notificati...
FAILED src/tribler/test_unit/core/libtorrent/download_manager/test_download_manager.py::TestDownloadManager::test_update_trackers_list - AttributeError: type object &#x27;category_t&#x27; has no attribute &#x27;debug_notificati...
FAILED src/tribler/test_unit/core/libtorrent/download_manager/test_download_manager.py::TestDownloadManager::test_update_trackers_list_append - AttributeError: type object &#x27;category_t&#x27; has no attribute &#x27;debug_notificati...
FAILED src/tribler/test_unit/core/libtorrent/download_manager/test_download_state.py::TestDownloadState::test_get_files_completion - AttributeError: &#x27;torrent_info&#x27; object has no attribute &#x27;file_at&#x27;
FAILED src/tribler/test_unit/core/libtorrent/download_manager/test_download_state.py::TestDownloadState::test_get_files_completion_zero_length_file - AttributeError: &#x27;torrent_info&#x27; object has no attribute &#x27;file_at&#x27;
FAILED src/tribler/test_unit/core/libtorrent/download_manager/test_download_state.py::TestDownloadState::test_initialize_with_status - AttributeError: &#x27;torrent_status&#x27; object has no attribute &#x27;error&#x27;. Did you m...
FAILED src/tribler/test_unit/core/libtorrent/download_manager/test_stream.py::TestStream::test_bytes_to_pieces - AttributeError: &#x27;torrent_info&#x27; object has no attribute &#x27;file_at&#x27;
FAILED src/tribler/test_unit/core/libtorrent/download_manager/test_stream.py::TestStream::test_enable - AttributeError: &#x27;torrent_info&#x27; object has no attribute &#x27;file_at&#x27;
FAILED src/tribler/test_unit/core/libtorrent/download_manager/test_stream.py::TestStream::test_enable_buffer - AttributeError: &#x27;torrent_info&#x27; object has no attribute &#x27;file_at&#x27;
FAILED src/tribler/test_unit/core/libtorrent/download_manager/test_stream.py::TestStream::test_enable_have_pieces - AttributeError: &#x27;torrent_info&#x27; object has no attribute &#x27;file_at&#x27;
FAILED src/tribler/test_unit/core/libtorrent/download_manager/test_stream.py::TestStream::test_enable_header_footer - AttributeError: &#x27;torrent_info&#x27; object has no attribute &#x27;file_at&#x27;
FAILED src/tribler/test_unit/core/libtorrent/download_manager/test_stream.py::TestStream::test_enable_no_buffering - AttributeError: &#x27;torrent_info&#x27; object has no attribute &#x27;file_at&#x27;
FAILED src/tribler/test_unit/core/libtorrent/download_manager/test_stream.py::TestStream::test_reset_priorities_default - AttributeError: &#x27;torrent_info&#x27; object has no attribute &#x27;file_at&#x27;
FAILED src/tribler/test_unit/core/libtorrent/download_manager/test_stream.py::TestStream::test_reset_priorities_given - AttributeError: &#x27;torrent_info&#x27; object has no attribute &#x27;file_at&#x27;
FAILED src/tribler/test_unit/core/libtorrent/download_manager/test_stream.py::TestStream::test_reset_priorities_prio - AttributeError: &#x27;torrent_info&#x27; object has no attribute &#x27;file_at&#x27;
FAILED src/tribler/test_unit/core/libtorrent/download_manager/test_stream.py::TestStream::test_update_priorities_all_missing - AttributeError: &#x27;torrent_info&#x27; object has no attribute &#x27;file_at&#x27;
FAILED src/tribler/test_unit/core/libtorrent/download_manager/test_stream.py::TestStream::test_update_priorities_offset_buffer - AttributeError: &#x27;torrent_info&#x27; object has no attribute &#x27;file_at&#x27;
FAILED src/tribler/test_unit/core/libtorrent/download_manager/test_stream.py::TestStream::test_update_priorities_single_missing - AttributeError: &#x27;torrent_info&#x27; object has no attribute &#x27;file_at&#x27;
FAILED src/tribler/test_unit/core/libtorrent/download_manager/test_stream.py::TestStream::test_update_priorities_sparse - AttributeError: &#x27;torrent_info&#x27; object has no attribute &#x27;file_at&#x27;
=== 88 failed, 421 passed, 1 skipped, 6 deselected, 5288 warnings in 42.36s ====</pre>
