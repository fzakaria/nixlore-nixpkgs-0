From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fireminipro: init at v0.0.7
Date: Wed, 15 Oct 2025 22:19:01 +0000
Message-ID: <452097.r3342536442@nixpkgs.nixlore.dev>
In-Reply-To: <452097@nixpkgs.nixlore.dev>
References: <452097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452097#pullrequestreview-3342536442
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Darwin build failure caused by this in `CMakeLists.txt`:
```cmake
if(APPLE)
  if(NOT DEFINED _icns_name OR _icns_name STREQUAL "")
    set(_icns_name "appicon.icns")
  endif()
  add_custom_command(TARGET ${PROJECT_NAME} POST_BUILD
    COMMAND ${CMAKE_COMMAND} -E copy_if_different "${APPICON_ICNS}" "$<TARGET_BUNDLE_DIR:${PROJECT_NAME}>/Contents/Resources/${_icns_name}"
    COMMAND ${CMAKE_COMMAND} -E touch "$<TARGET_BUNDLE_DIR:${PROJECT_NAME}>/Contents/Resources/${_icns_name}"
    COMMAND ${CMAKE_COMMAND} -E touch "$<TARGET_BUNDLE_DIR:${PROJECT_NAME}>/Contents/Info.plist"
    COMMAND ${CMAKE_COMMAND} -E touch $<TARGET_BUNDLE_DIR:${PROJECT_NAME}>
    COMMAND /bin/sh -c "/usr/bin/osascript -e 'tell application \\\"Finder\\\" to update POSIX file \\\"$<TARGET_BUNDLE_DIR:${PROJECT_NAME}>\\\"' || true"
    COMMENT "Touching bundle assets to refresh Finder icon"
  )
endif()
```
