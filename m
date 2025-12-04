From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-cpp: 2.43.0 -> 2.44.0
Date: Thu, 04 Dec 2025 23:51:18 +0000
Message-ID: <467916.c3614767811@nixpkgs.nixlore.dev>
In-Reply-To: <467916@nixpkgs.nixlore.dev>
References: <467916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467916#issuecomment-3614767811
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://github.com/googleapis/google-cloud-cpp/commit/30acc3c57ab19aed3f94f2fa673ff255c32c6b70, the configure phase fails with:
```
CMake Error at cmake/GoogleCloudCppCommon.cmake:134 (target_link_libraries):
  Target "spanner_instance_admin_client_samples" links to:

    google-cloud-cpp::universe_domain

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.

Call Stack (most recent call first):
  cmake/GoogleCloudCppCommon.cmake:155 (google_cloud_cpp_add_samples_relative)
  google/cloud/spanner/admin/samples/CMakeLists.txt:19 (google_cloud_cpp_add_samples)
```

I was able to fix the build by dong **both**:
1. Appending `universe_domain` to the list of features to build (`GOOGLE_CLOUD_CPP_LEGACY_FEATURES`, see https://github.com/googleapis/google-cloud-cpp/blob/v2.44.0/cmake/GoogleCloudCppFeatures.cmake#L23-L24)
2. Enabling (supposedly legacy) `GOOGLE_CLOUD_CPP_ENABLE_UNIVERSE_DOMAIN`
