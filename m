From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fireminipro: init at v0.0.7
Date: Mon, 20 Oct 2025 18:57:50 +0000
Message-ID: <452097.c3423355481@nixpkgs.nixlore.dev>
In-Reply-To: <452097@nixpkgs.nixlore.dev>
References: <452097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452097#issuecomment-3423355481
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `darwin-finder.patch`:
>
> ```diff
> diff --git i/CMakeLists.txt w/CMakeLists.txt
> index 602273f..be0bb88 100644
> --- i/CMakeLists.txt
> +++ w/CMakeLists.txt
> @@ -176,11 +176,8 @@ if(APPLE)
>      set(_icns_name "appicon.icns")
>    endif()
>    add_custom_command(TARGET ${PROJECT_NAME} POST_BUILD
> -    COMMAND ${CMAKE_COMMAND} -E copy_if_different "${APPICON_ICNS}" "$<TARGET_BUNDLE_DIR:${PROJECT_NAME}>/Contents/Resources/${_icns_name}"
>      COMMAND ${CMAKE_COMMAND} -E touch "$<TARGET_BUNDLE_DIR:${PROJECT_NAME}>/Contents/Resources/${_icns_name}"
>      COMMAND ${CMAKE_COMMAND} -E touch "$<TARGET_BUNDLE_DIR:${PROJECT_NAME}>/Contents/Info.plist"
>      COMMAND ${CMAKE_COMMAND} -E touch $<TARGET_BUNDLE_DIR:${PROJECT_NAME}>
> -    COMMAND /bin/sh -c "/usr/bin/osascript -e 'tell application \\\"Finder\\\" to update POSIX file \\\"$<TARGET_BUNDLE_DIR:${PROJECT_NAME}>\\\"' || true"
> -    COMMENT "Touching bundle assets to refresh Finder icon"
>    )
>  endif()
> ```
>
> This should be enough to fix it. I tested on my friend's Macintosh.

Build failing because you need to add this patch.
