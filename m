From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: gradle fetchDeps overriding url
Date: Wed, 25 Mar 2026 00:37:29 +0000
Message-ID: <501643.c4122356032@nixpkgs.nixlore.dev>
In-Reply-To: <501643@nixpkgs.nixlore.dev>
References: <501643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501643#issuecomment-4122356032
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be coming from Lint: see [code](https://cs.android.com/android-studio/platform/tools/base/+/mirror-goog-studio-main:lint/libs/lint-checks/src/main/java/com/android/tools/lint/checks/GooglePlaySdkIndex.kt?q=SDK_INDEX_SNAPSHOT_TEST_BASE_URL_ENV_VAR&ss=android-studio%2Fplatform%2Ftools%2Fbase).

You can try a few things:

- Disable Lint checks, which is probably wise as they are not very useful unless you are developing an application or library to publish on the Play Store. You can do this with something like `-x lintVitalRelease` added to the Gradle build or check flags.
- Set the SDK index URL to a dummy file by overriding the `SDK_INDEX_TEST_BASE_URL` environment variable with a `file://` URL. Unfortunately the snapshot is a Protobuf message so I'm not sure how to generate a valid dummy file, or if setting it to nonsense would work.
- Disable the following Lint checks, either via a `lint.xml` file or via Gradle:
  - "PlaySdkIndexDeprecated": Library is marked as deprecated in SDK Index
  - "PlaySdkIndexGenericIssues": Library has issues in SDK Index
  - "PlaySdkIndexNonCompliant": Library has policy issues in SDK Index
  - "PlaySdkIndexVulnerability": Library has vulnerability issues in SDK Index

But this is kind of a terrible situation to be in. I would ordinarily recommend running Gradle with the `--offline` flag, which is passed to Lint and respected there, but that would prevent the MITM proxy from locking other resources. So probably disabling Lint is the best option for now.
