From: "aikdog" <aikdog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: telegram-desktop
Date: Fri, 13 Mar 2026 19:40:34 +0000
Message-ID: <499656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499656
X-GitHub-Login: aikdog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

nix-shell -p telegram-desktop

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixos/release-25.11/nixpkgs.telegram-desktop.x86_64-linux

### Relevant log output
```console
[984/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/calls/group/calls_group_stars_box.cpp.o
[985/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/calls/group/calls_group_toasts.cpp.o
[986/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/calls/group/calls_group_messages.cpp.o
[987/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/calls/group/calls_group_common.cpp.o
[988/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/calls/group/calls_group_rtmp.cpp.o
[989/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/calls/group/calls_group_viewport_raster.cpp.o
[990/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/calls/group/calls_group_message_field.cpp.o
[991/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/calls/group/calls_group_invite_controller.cpp.o
/build/source/Telegram/SourceFiles/calls/group/calls_group_invite_controller.cpp: In member function 'virtual void Calls::Group::{anonymous}::PrioritizedInviteSelector(const ConfInviteStyles&, std::vector<gsl::not_null<UserData*> >, Fn<bool(gsl::not_null<PeerListRow*>, bool, anim::type)>, Fn<bool()>, Fn<void(bool)>)::PrioritizedController::prepare()':
/build/source/Telegram/SourceFiles/calls/group/calls_group_invite_controller.cpp:347:41: warning: loop variable 'user' creates a copy from type 'const gsl::not_null<UserData*>' [-Wrange-loop-construct]
  347 |                         for (const auto user : _users) {
      |                                         ^~~~
/build/source/Telegram/SourceFiles/calls/group/calls_group_invite_controller.cpp:347:41: note: use reference type to prevent copying
  347 |                         for (const auto user : _users) {
      |                                         ^~~~
      |                                         &
/build/source/Telegram/SourceFiles/calls/group/calls_group_invite_controller.cpp: In constructor 'Calls::Group::{anonymous}::ConfInviteController::ConfInviteController(gsl::not_null<Main::Session*>, Calls::Group::{anonymous}::ConfInviteStyles, base::flat_set<gsl::not_null<UserData*> >, Fn<void()>, std::vector<gsl::not_null<UserData*> >)':
/build/source/Telegram/SourceFiles/calls/group/calls_group_invite_controller.cpp:488:33: warning: loop variable 'user' creates a copy from type 'const gsl::not_null<UserData*>' [-Wrange-loop-construct]
  488 |                 for (const auto user : _prioritize) {
      |                                 ^~~~
/build/source/Telegram/SourceFiles/calls/group/calls_group_invite_controller.cpp:488:33: note: use reference type to prevent copying
  488 |                 for (const auto user : _prioritize) {
      |                                 ^~~~
      |                                 &
In file included from /build/source/Telegram/SourceFiles/boxes/peer_list_controllers.h:10,
                 from /build/source/Telegram/SourceFiles/info/profile/info_profile_members_controllers.h:10,
                 from /build/source/Telegram/SourceFiles/boxes/peers/edit_participants_box.h:14,
                 from /build/source/Telegram/SourceFiles/calls/group/calls_group_invite_controller.h:10,
                 from /build/source/Telegram/SourceFiles/calls/group/calls_group_invite_controller.cpp:8:
/build/source/Telegram/SourceFiles/boxes/peer_list_box.h: In instantiation of 'void PeerListDelegate::peerListAddSelectedPeers(PeerDataRange&&) [with PeerDataRange = std::vector<gsl::not_null<PeerData*> >]':
/build/source/Telegram/SourceFiles/calls/group/calls_group_invite_controller.cpp:655:39:   required from here
  655 |                 delegate()->peerListAddSelectedPeers(
      |                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
  656 |                         std::vector<not_null<PeerData*>>());
      |                         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/Telegram/SourceFiles/boxes/peer_list_box.h:375:33: warning: loop variable 'peer' creates a copy from type 'const gsl::not_null<PeerData*>' [-Wrange-loop-construct]
  375 |                 for (const auto peer : range) {
      |                                 ^~~~
/build/source/Telegram/SourceFiles/boxes/peer_list_box.h:375:33: note: use reference type to prevent copying
  375 |                 for (const auto peer : range) {
      |                                 ^~~~
      |                                 &
[992/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/calls/group/calls_group_viewport_opengl.cpp.o
[993/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/calls/group/calls_volume_item.cpp.o
[994/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/calls/group/calls_group_viewport_tile.cpp.o
[995/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/calls/group/calls_group_messages_ui.cpp.o
[996/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/calls/group/calls_group_viewport.cpp.o
[997/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/calls/calls_signal_bars.cpp.o
[998/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/calls/calls_panel_background.cpp.o
[999/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/calls/calls_emoji_fingerprint.cpp.o
[1000/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/calls/group/calls_group_settings.cpp.o
/build/source/Telegram/SourceFiles/calls/group/calls_group_settings.cpp: In lambda function:
/build/source/Telegram/SourceFiles/calls/group/calls_group_settings.cpp:200:33: warning: loop variable 'thread' creates a copy from type 'const gsl::not_null<Data::Thread*>' [-Wrange-loop-construct]
  200 |                 for (const auto thread : result) {
      |                                 ^~~~~~
/build/source/Telegram/SourceFiles/calls/group/calls_group_settings.cpp:200:33: note: use reference type to prevent copying
  200 |                 for (const auto thread : result) {
      |                                 ^~~~~~
      |                                 &
[1001/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/calls/calls_video_bubble.cpp.o
[1002/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/calls/calls_userpic.cpp.o
[1003/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/calls/calls_window.cpp.o
[1004/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/chat_helpers/bot_command.cpp.o
[1005/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/calls/calls_video_incoming.cpp.o
[1006/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/chat_helpers/compose/compose_show.cpp.o
[1007/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/chat_helpers/bot_keyboard.cpp.o
[1008/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/boxes/star_gift_auction_box.cpp.o
/build/source/Telegram/SourceFiles/boxes/star_gift_auction_box.cpp: In function 'TextWithEntities Ui::ActiveAuctionsTitle(const Data::ActiveAuctions&)':
/build/source/Telegram/SourceFiles/boxes/star_gift_auction_box.cpp:1826:25: warning: loop variable 'auction' creates a copy from type 'const gsl::not_null<Data::GiftAuctionState*>' [-Wrange-loop-construct]
 1826 |         for (const auto auction : list | ranges::views::take(3)) {
      |                         ^~~~~~~
/build/source/Telegram/SourceFiles/boxes/star_gift_auction_box.cpp:1826:25: note: use reference type to prevent copying
 1826 |         for (const auto auction : list | ranges::views::take(3)) {
      |                         ^~~~~~~
      |                         &
/build/source/Telegram/SourceFiles/boxes/star_gift_auction_box.cpp: In function 'Ui::ManyAuctionsState Ui::ActiveAuctionsState(const Data::ActiveAuctions&)':
/build/source/Telegram/SourceFiles/boxes/star_gift_auction_box.cpp:1854:25: warning: loop variable 'auction' creates a copy from type 'const gsl::not_null<Data::GiftAuctionState*>' [-Wrange-loop-construct]
 1854 |         for (const auto auction : list) {
      |                         ^~~~~~~
/build/source/Telegram/SourceFiles/boxes/star_gift_auction_box.cpp:1854:25: note: use reference type to prevent copying
 1854 |         for (const auto auction : list) {
      |                         ^~~~~~~
      |                         &
/build/source/Telegram/SourceFiles/boxes/star_gift_auction_box.cpp: In function 'Fn<void()> Ui::ActiveAuctionsCallback(gsl::not_null<Window::SessionController*>, const Data::ActiveAuctions&)':
/build/source/Telegram/SourceFiles/boxes/star_gift_auction_box.cpp:2039:25: warning: loop variable 'auction' creates a copy from type 'const gsl::not_null<Data::GiftAuctionState*>' [-Wrange-loop-construct]
 2039 |         for (const auto auction : list) {
      |                         ^~~~~~~
/build/source/Telegram/SourceFiles/boxes/star_gift_auction_box.cpp:2039:25: note: use reference type to prevent copying
 2039 |         for (const auto auction : list) {
      |                         ^~~~~~~
      |                         &
[1009/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/chat_helpers/emoji_interactions.cpp.o
[1010/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/calls/group/calls_group_call.cpp.o
[1011/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/calls/calls_box_controller.cpp.o
[1012/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/calls/calls_call.cpp.o
[1013/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/calls/group/calls_group_members.cpp.o
[1014/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/chat_helpers/spellchecker_common.cpp.o
FAILED: [code=1] Telegram/CMakeFiles/Telegram.dir/SourceFiles/chat_helpers/spellchecker_common.cpp.o 
/nix/store/0j1ajvl2qwwb9n5a91hzd0j98fk9fa3k-gcc-wrapper-14.3.0/bin/g++ -DGI_INLINE -DGLIB_VERSION_MAX_ALLOWED=GLIB_VERSION_2_56 -DGLIB_VERSION_MIN_REQUIRED=GLIB_VERSION_2_56 -DG_LOG_DOMAIN=\"Telegram\" -DKCOREADDONS_LIB -DLOT_BUILD -DQT_CORE_LIB -DQT_DBUS_LIB -DQT_DEPRECATED_WARNINGS_SINCE=0x051500 -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_NO_CAST_FROM_BYTEARRAY -DQT_NO_DEBUG -DQT_NO_KEYWORDS -DQT_OPENGLWIDGETS_LIB -DQT_OPENGL_LIB -DQT_QMLINTEGRATION_LIB -DQT_QML_LIB -DQT_QUICKWIDGETS_LIB -DQT_QUICK_LIB -DQT_SVG_LIB -DQT_WAYLANDCOMPOSITOR_LIB -DQT_WIDGETS_LIB -DTDESKTOP_API_HASH=d524b414d21f4d37f08684c1df41ac9c -DTDESKTOP_API_ID=611335 -DTDESKTOP_DISABLE_AUTOUPDATE -DTDESKTOP_DISABLE_CRASH_REPORTS -DTDESKTOP_USE_PACKAGED -DTGCALLS_USE_STD_OPTIONAL -DXXH_EXPORT -I/build/source/Telegram/SourceFiles -I/build/source/Telegram/ThirdParty/tgcalls -I/build/source/Telegram/lib_base -I/build/source/Telegram/lib_rpl -I/build/source/Telegram/lib_crl -I/build/source/cmake/external/glib/cppgir -I/build/source/cmake/external/glib/cppgir/override -I/build/source/cmake/external/glib/cppgir/expected-lite/include -I/build/source/Telegram/lib_tl -I/build/source/Telegram/lib_ui -I/build/source/Telegram/lib_ui/emoji_suggestions -I/build/source/Telegram/lib_lottie -I/build/source/Telegram/lib_webrtc -I/build/source/Telegram/lib_spellcheck -I/build/source/Telegram/lib_storage -I/build/source/Telegram/lib_qr -I/build/source/Telegram/ThirdParty/QR/cpp -I/build/source/Telegram/lib_webview -I/build/source/Telegram/SourceFiles/payments -I/build/source/Telegram/ThirdParty/rlottie/inc -isystem /build/source/build/Telegram/gen -isystem /build/source/build/Telegram/Telegram_autogen/include -isystem /nix/store/cqwvfg776qvsy5lf8r8i6agislip69a6-qtbase-6.10.1/include/QtCore -isystem /nix/store/cqwvfg776qvsy5lf8r8i6agislip69a6-qtbase-6.10.1/mkspecs/linux-g++ -isystem /nix/store/cqwvfg776qvsy5lf8r8i6agislip69a6-qtbase-6.10.1/include/QtCore/6.10.1 -isystem /nix/store/cqwvfg776qvsy5lf8r8i6agislip69a6-qtbase-6.10.1/include/QtCore/6.10.1/QtCore -isystem /nix/store/cqwvfg776qvsy5lf8r8i6agislip69a6-qtbase-6.10.1/include/QtGui -isystem /nix/store/cqwvfg776qvsy5lf8r8i6agislip69a6-qtbase-6.10.1/include/QtGui/6.10.1 -isystem /nix/store/cqwvfg776qvsy5lf8r8i6agislip69a6-qtbase-6.10.1/include/QtGui/6.10.1/QtGui -isystem /nix/store/cqwvfg776qvsy5lf8r8i6agislip69a6-qtbase-6.10.1/include/QtWidgets -isystem /nix/store/cqwvfg776qvsy5lf8r8i6agislip69a6-qtbase-6.10.1/include/QtWidgets/6.10.1 -isystem /nix/store/cqwvfg776qvsy5lf8r8i6agislip69a6-qtbase-6.10.1/include/QtWidgets/6.10.1/QtWidgets -isystem /nix/store/cqwvfg776qvsy5lf8r8i6agislip69a6-qtbase-6.10.1/include/QtNetwork -isystem /nix/store/jl1kwrfxy14822a2czlv51vcdq1cb6yc-qtsvg-6.10.1/include/QtSvg -isystem /nix/store/cqwvfg776qvsy5lf8r8i6agislip69a6-qtbase-6.10.1/include/QtOpenGL -isystem /nix/store/cqwvfg776qvsy5lf8r8i6agislip69a6-qtbase-6.10.1/include/QtOpenGLWidgets -isystem /nix/store/cqwvfg776qvsy5lf8r8i6agislip69a6-qtbase-6.10.1/include/QtDBus -isystem /nix/store/a2gyv1xdsji6yjwgwb2gy7h43lyy453z-qtdeclarative-6.10.1/include/QtQuick -isystem /nix/store/a2gyv1xdsji6yjwgwb2gy7h43lyy453z-qtdeclarative-6.10.1/include/QtQml -isystem /nix/store/a2gyv1xdsji6yjwgwb2gy7h43lyy453z-qtdeclarative-6.10.1/include/QtQmlIntegration -isystem /nix/store/a2gyv1xdsji6yjwgwb2gy7h43lyy453z-qtdeclarative-6.10.1/include/QtQuickWidgets -isystem /nix/store/xzrdmarcyv3rvgf4dxi51583bspjfzz2-qtwayland-6.10.1/include/QtWaylandCompositor -isystem /nix/store/pbb4q8q0pd1avklp28cds23acs7zq1r3-tl-expected-1.1.0/share -isystem /nix/store/ryfblq4ywagcsa1d9dg5dxwzlyvhdncq-kcoreaddons-6.20.0-dev/include/KF6/KCoreAddons -isystem /build/source/build/Telegram/lib_base/gen -isystem /build/source/build/gen -isystem /nix/store/yg38p4p4js1bddhl10d4a92cf7ksf3k1-glib-2.86.3-dev/include/gio-unix-2.0 -isystem /nix/store/yg38p4p4js1bddhl10d4a92cf7ksf3k1-glib-2.86.3-dev/include/glib-2.0 -isystem /nix/store/mg151w65chcirlr7398jrz916wrfh3gg-glib-2.86.3/lib/glib-2.0/include -isystem /build/source/build/Telegram/lib_ui/gen -isystem /nix/store/537knifdgkmf4hxs6xi0ws6p0xq6rx3y-openal-soft-1.24.3/include/AL -isystem /build/source/build/Telegram/lib_webview/gen -O3 -DNDEBUG -std=gnu++20 -fPIC -fno-strict-aliasing -pipe -Wall -Wextra -Wno-unused-parameter -Wno-switch -Wno-maybe-uninitialized -Wno-missing-field-initializers -Wno-sign-compare -Wno-deprecated -Wno-deprecated-declarations -Winvalid-pch -include /build/source/build/Telegram/CMakeFiles/Telegram.dir/cmake_pch.hxx -MD -MT Telegram/CMakeFiles/Telegram.dir/SourceFiles/chat_helpers/spellchecker_common.cpp.o -MF Telegram/CMakeFiles/Telegram.dir/SourceFiles/chat_helpers/spellchecker_common.cpp.o.d -o Telegram/CMakeFiles/Telegram.dir/SourceFiles/chat_helpers/spellchecker_common.cpp.o -c /build/source/Telegram/SourceFiles/chat_helpers/spellchecker_common.cpp
In file included from /build/source/Telegram/SourceFiles/chat_helpers/spellchecker_common.cpp:13:
/build/source/Telegram/lib_base/base/zlib_help.h:9:10: fatal error: zip.h: No such file or directory
    9 | #include <zip.h>
      |          ^~~~~~~
compilation terminated.
[1015/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/chat_helpers/emoji_sets_manager.cpp.o
[1016/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/chat_helpers/share_message_phrase_factory.cpp.o
[1017/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/chat_helpers/stickers_dice_pack.cpp.o
[1018/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/calls/calls_panel.cpp.o
[1019/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/chat_helpers/emoji_keywords.cpp.o
[1020/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/chat_helpers/emoji_suggestions_widget.cpp.o
[1021/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/calls/calls_instance.cpp.o
[1022/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/calls/calls_top_bar.cpp.o
[1023/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/chat_helpers/stickers_emoji_pack.cpp.o
[1024/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/chat_helpers/gifs_list_widget.cpp.o
[1025/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/chat_helpers/emoji_list_widget.cpp.o
[1026/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/chat_helpers/field_autocomplete.cpp.o
/build/source/Telegram/SourceFiles/chat_helpers/field_autocomplete.cpp: In member function 'void ChatHelpers::FieldAutocomplete::updateFiltered(bool)':
/build/source/Telegram/SourceFiles/chat_helpers/field_autocomplete.cpp:502:41: warning: loop variable 'user' creates a copy from type 'const gsl::not_null<UserData*>' [-Wrange-loop-construct]
  502 |                         for (const auto user : _chat->lastAuthors) {
      |                                         ^~~~
/build/source/Telegram/SourceFiles/chat_helpers/field_autocomplete.cpp:502:41: note: use reference type to prevent copying
  502 |                         for (const auto user : _chat->lastAuthors) {
      |                                         ^~~~
      |                                         &
/build/source/Telegram/SourceFiles/chat_helpers/field_autocomplete.cpp:533:49: warning: loop variable 'user' creates a copy from type 'const gsl::not_null<UserData*>' [-Wrange-loop-construct]
  533 |                                 for (const auto user : _channel->mgInfo->lastParticipants) {
      |                                                 ^~~~
/build/source/Telegram/SourceFiles/chat_helpers/field_autocomplete.cpp:533:49: note: use reference type to prevent copying
  533 |                                 for (const auto user : _channel->mgInfo->lastParticipants) {
      |                                                 ^~~~
      |                                                 &
[1027/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/calls/group/calls_group_panel.cpp.o
[1028/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/chat_helpers/message_field.cpp.o
[1029/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/boxes/star_gift_box.cpp.o
/build/source/Telegram/SourceFiles/boxes/star_gift_box.cpp: In lambda function:
/build/source/Telegram/SourceFiles/boxes/star_gift_box.cpp:2501:41: warning: loop variable 'user' creates a copy from type 'const gsl::not_null<UserData*>' [-Wrange-loop-construct]
 2501 |                         for (const auto user : usersWithBirthdays) {
      |                                         ^~~~
/build/source/Telegram/SourceFiles/boxes/star_gift_box.cpp:2501:41: note: use reference type to prevent copying
 2501 |                         for (const auto user : usersWithBirthdays) {
      |                                         ^~~~
      |                                         &
ninja: build stopped: subcommand failed.
error: Cannot build '/nix/store/zxsv6dxxhpccw2g9yd5d7nd6ixbd2w4p-telegram-desktop-unwrapped-6.4.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/xlqwxv6jq856rx0ay8slfswn96a84w8r-telegram-desktop-unwrapped-6.4.1
       Last 25 log lines:
       >   502 |                         for (const auto user : _chat->lastAuthors) {
       >       |                                         ^~~~
       > /build/source/Telegram/SourceFiles/chat_helpers/field_autocomplete.cpp:502:41: note: use reference type to prevent copying
       >   502 |                         for (const auto user : _chat->lastAuthors) {
       >       |                                         ^~~~
       >       |                                         &
       > /build/source/Telegram/SourceFiles/chat_helpers/field_autocomplete.cpp:533:49: warning: loop variable 'user' creates a copy from type 'const gsl::not_null<UserData*>' [-Wrange-loop-construct]
       >   533 |                                 for (const auto user : _channel->mgInfo->lastParticipants) {
       >       |                                                 ^~~~
       > /build/source/Telegram/SourceFiles/chat_helpers/field_autocomplete.cpp:533:49: note: use reference type to prevent copying
       >   533 |                                 for (const auto user : _channel->mgInfo->lastParticipants) {
       >       |                                                 ^~~~
       >       |                                                 &
       > [1027/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/calls/group/calls_group_panel.cpp.o
       > [1028/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/chat_helpers/message_field.cpp.o
       > [1029/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/boxes/star_gift_box.cpp.o
       > /build/source/Telegram/SourceFiles/boxes/star_gift_box.cpp: In lambda function:
       > /build/source/Telegram/SourceFiles/boxes/star_gift_box.cpp:2501:41: warning: loop variable 'user' creates a copy from type 'const gsl::not_null<UserData*>' [-Wrange-loop-construct]
       >  2501 |                         for (const auto user : usersWithBirthdays) {
       >       |                                         ^~~~
       > /build/source/Telegram/SourceFiles/boxes/star_gift_box.cpp:2501:41: note: use reference type to prevent copying
       >  2501 |                         for (const auto user : usersWithBirthdays) {
       >       |                                         ^~~~
       >       |                                         &
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix-store -l /nix/store/zxsv6dxxhpccw2g9yd5d7nd6ixbd2w4p-telegram-desktop-unwrapped-6.4.1.drv
error: Cannot build '/nix/store/avdhlqhq6fkgm9dlix1x68cpzcga8zrm-telegram-desktop-6.4.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jjqhyrb1nvn2xaj84f2nis63vpiqmgfk-telegram-desktop-6.4.1
```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.74, NixOS, 25.11 (Xantusia), 25.11.6820.c581273b8d5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/p0kynq896igqkh7mjwf5dmjnf6c7fnkb-nixos-25.11/nixos`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/499656
