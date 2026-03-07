From: "denballakh" <denballakh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegram-desktop: Build failure: telegram-desktop (zip.h: No such file or directory)
Date: Sat, 07 Mar 2026 17:38:48 +0000
Message-ID: <497549.c4016997320@nixpkgs.nixlore.dev>
In-Reply-To: <497549@nixpkgs.nixlore.dev>
References: <497549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497549#issuecomment-4016997320
X-GitHub-Login: denballakh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a different build error:
```c
error: Cannot build '/nix/store/zxsv6dxxhpccw2g9yd5d7nd6ixbd2w4p-telegram-desktop-unwrapped-6.4.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/xlqwxv6jq856rx0ay8slfswn96a84w8r-telegram-desktop-unwrapped-6.4.1
       Last 25 log lines:
       >       |          ^~~~~~~
       > compilation terminated.
       > [1021/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/chat_helpers/emoji_keywords.cpp.o
       > [1022/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/chat_helpers/emoji_suggestions_widget.cpp.o
       > [1023/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/chat_helpers/share_message_phrase_factory.cpp.o
       > [1024/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/chat_helpers/gifs_list_widget.cpp.o
       > [1025/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/chat_helpers/emoji_list_widget.cpp.o
       > [1026/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/chat_helpers/field_autocomplete.cpp.o
       > /build/source/Telegram/SourceFiles/chat_helpers/field_autocomplete.cpp: In member function 'void ChatHelpers::FieldAutocomplete::updateFiltered(bool)':
       > /build/source/Telegram/SourceFiles/chat_helpers/field_autocomplete.cpp:502:41: warning: loop variable 'user' creates a copy from type 'const gsl::not_null<UserData*>' [-Wrange-loop-construct]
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
       > [1027/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/chat_helpers/message_field.cpp.o
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/zxsv6dxxhpccw2g9yd5d7nd6ixbd2w4p-telegram-desktop-unwrapped-6.4.1.drv
error: Cannot build '/nix/store/avdhlqhq6fkgm9dlix1x68cpzcga8zrm-telegram-desktop-6.4.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jjqhyrb1nvn2xaj84f2nis63vpiqmgfk-telegram-desktop-6.4.1
```
