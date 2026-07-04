From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-06-27
Date: Sat, 04 Jul 2026 00:33:59 +0000
Message-ID: <535855.c4880016732@nixpkgs.nixlore.dev>
In-Reply-To: <535855@nixpkgs.nixlore.dev>
References: <535855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535855#issuecomment-4880016732
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] awscli2 (test failures after relaxing urllib3 @davegallant @devusb @anthonyroussel
  ```
  FAILED tests/unit/customizations/s3/test_factory.py::TestTransferManagerFactory::test_can_disable_tls_using_endpoint_scheme_for_crt_manager - RuntimeError: 1033 (AWS_IO_TLS_CTX_ERROR): Failed to create tls context
  FAILED tests/unit/customizations/s3/test_factory.py::TestTransferManagerFactory::test_crt_recommended_target_throughput_default - RuntimeError: 1033 (AWS_IO_TLS_CTX_ERROR): Failed to create tls context
  FAILED tests/unit/customizations/s3/test_factory.py::TestTransferManagerFactory::test_default_part_size_for_crt_manager - RuntimeError: 1033 (AWS_IO_TLS_CTX_ERROR): Failed to create tls context
  FAILED tests/unit/customizations/s3/test_factory.py::TestTransferManagerFactory::test_disable_botocore_credentials_for_crt_manager - RuntimeError: 1033 (AWS_IO_TLS_CTX_ERROR): Failed to create tls context
  FAILED tests/unit/customizations/s3/test_factory.py::TestTransferManagerFactory::test_falls_back_to_session_region_for_crt_manager - RuntimeError: 1033 (AWS_IO_TLS_CTX_ERROR): Failed to create tls context
  FAILED tests/unit/customizations/s3/test_factory.py::TestTransferManagerFactory::test_fio_options_configure_for_crt_manager - RuntimeError: 1033 (AWS_IO_TLS_CTX_ERROR): Failed to create tls context
  FAILED tests/unit/customizations/s3/test_factory.py::TestTransferManagerFactory::test_multipart_chunksize_configure_for_crt_manager - RuntimeError: 1033 (AWS_IO_TLS_CTX_ERROR): Failed to create tls context
  FAILED tests/unit/customizations/s3/test_factory.py::TestTransferManagerFactory::test_target_bandwidth_configure_for_crt_manager - RuntimeError: 1033 (AWS_IO_TLS_CTX_ERROR): Failed to create tls context
  FAILED tests/unit/customizations/s3/test_factory.py::TestTransferManagerFactory::test_target_bandwidth_uses_crt_recommended_throughput - RuntimeError: 1033 (AWS_IO_TLS_CTX_ERROR): Failed to create tls context
  FAILED tests/unit/customizations/s3/test_factory.py::TestTransferManagerFactory::test_uses_botocore_credentials_for_crt_manager - RuntimeError: 1033 (AWS_IO_TLS_CTX_ERROR): Failed to create tls context
  FAILED tests/unit/customizations/s3/test_factory.py::TestTransferManagerFactory::test_uses_endpoint_url_parameter_for_crt_manager - RuntimeError: 1033 (AWS_IO_TLS_CTX_ERROR): Failed to create tls context
  FAILED tests/unit/customizations/s3/test_factory.py::TestTransferManagerFactory::test_uses_region_parameter_for_crt_manager - RuntimeError: 1033 (AWS_IO_TLS_CTX_ERROR): Failed to create tls context
  FAILED tests/unit/customizations/s3/test_factory.py::TestTransferManagerFactory::test_uses_tls_by_default_for_crt_manager - RuntimeError: 1033 (AWS_IO_TLS_CTX_ERROR): Failed to create tls context
  FAILED tests/unit/customizations/s3/test_factory.py::test_transfer_manager_cls_resolution[crt-extra_params3-False-False-CRTTransferManager] - RuntimeError: 1033 (AWS_IO_TLS_CTX_ERROR): Failed to create tls context
  FAILED tests/unit/customizations/s3/test_factory.py::test_transfer_manager_cls_resolution[None-extra_params5-True-False-CRTTransferManager] - RuntimeError: 1033 (AWS_IO_TLS_CTX_ERROR): Failed to create tls context
  FAILED tests/unit/customizations/s3/test_factory.py::test_transfer_manager_cls_resolution[auto-extra_params6-True-False-CRTTransferManager] - RuntimeError: 1033 (AWS_IO_TLS_CTX_ERROR): Failed to create tls context
  FAILED tests/unit/customizations/s3/test_factory.py::test_transfer_manager_cls_resolution[crt-extra_params8-True-False-CRTTransferManager] - RuntimeError: 1033 (AWS_IO_TLS_CTX_ERROR): Failed to create tls context
  FAILED tests/unit/customizations/s3/test_factory.py::test_transfer_manager_cls_resolution[crt-extra_params12-True-True-CRTTransferManager] - RuntimeError: 1033 (AWS_IO_TLS_CTX_ERROR): Failed to create tls context
  FAILED tests/unit/customizations/s3/test_factory.py::test_transfer_manager_cls_resolution[crt-extra_params20-False-False-CRTTransferManager] - RuntimeError: 1033 (AWS_IO_TLS_CTX_ERROR): Failed to create tls context
  FAILED tests/unit/customizations/s3/test_factory.py::test_factory_always_acquires_crt_transfer_lock_for_crt_manager[auto-True] - RuntimeError: 1033 (AWS_IO_TLS_CTX_ERROR): Failed to create tls context
  FAILED tests/unit/customizations/s3/test_factory.py::test_factory_always_acquires_crt_transfer_lock_for_crt_manager[crt-False] - RuntimeError: 1033 (AWS_IO_TLS_CTX_ERROR): Failed to create tls context
  FAILED tests/unit/customizations/s3/test_factory.py::test_factory_always_acquires_crt_transfer_lock_for_crt_manager[crt-True] - RuntimeError: 1033 (AWS_IO_TLS_CTX_ERROR): Failed to create tls context
  = 22 failed, 4532 passed, 4 skipped, 3 deselected, 2 warnings in 152.87s (0:02:32) =
  ```
