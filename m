From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.12.4 -> 3.13.1
Date: Fri, 05 Jun 2026 12:43:18 +0000
Message-ID: <518799.c4631645826@nixpkgs.nixlore.dev>
In-Reply-To: <518799@nixpkgs.nixlore.dev>
References: <518799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518799#issuecomment-4631645826
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to build on x86-linux, and some tests fail:

```
=================================== FAILURES ===================================
_________________________________ test_misc_12 _________________________________

    @pytest.mark.skipif(
        gdaltest.is_travis_branch("build-windows-conda"), reason="fails for unknown reason"
    )
    def test_misc_12():

        import test_cli_utilities

        gdal_translate_path = test_cli_utilities.get_gdal_translate_path()

        for i in range(gdal.GetDriverCount()):
            drv = gdal.GetDriver(i)
            md = drv.GetMetadata()
            if ("DCAP_CREATECOPY" in md or "DCAP_CREATE" in md) and "DCAP_RASTER" in md:

                nbands = 1
                if drv.ShortName == "WEBP" or drv.ShortName == "ADRG":
                    nbands = 3

                datatype = gdal.GDT_UInt8
                if drv.ShortName == "BT" or drv.ShortName == "BLX":
                    datatype = gdal.GDT_Int16
                elif (
                    drv.ShortName == "GTX"
                    or drv.ShortName == "NTv2"
                    or drv.ShortName == "Leveller"
                ):
                    datatype = gdal.GDT_Float32

                size = 1201
                if drv.ShortName == "BLX":
                    size = 128

                src_ds = gdal.GetDriverByName("GTiff").Create(
                    "/vsimem/misc_12_src.tif", size, size, nbands, datatype
                )
                set_gt = (2, 1.0 / size, 0, 49, 0, -1.0 / size)
                src_ds.SetGeoTransform(set_gt)
                src_ds.SetProjection(
                    'GEOGCS["WGS 84",DATUM["WGS_1984",SPHEROID["WGS 84",6378137,298.257223563]],PRIMEM["Greenwich",0],UNIT["degree",0.01745329251994328]]'
                )

                # Test to detect crashes
                with gdal.quiet_errors():
                    ds = drv.CreateCopy("/nonexistingpath" + get_filename(drv, ""), src_ds)
                if ds is None and gdal.GetLastErrorMsg() == "":
                    gdal.Unlink("/vsimem/misc_12_src.tif")
>                   pytest.fail(
                        "CreateCopy() into non existing dir fails without error message for driver %s"
                        % drv.ShortName
                    )
E                   Failed: CreateCopy() into non existing dir fails without error message for driver BAG

/build/source/build/autotest/gcore/misc.py:744: Failed
=============================== warnings summary ===============================
pyscripts/gdal2tiles/test_logger.py::test_gdal2tiles_logger
pyscripts/gdal2tiles/test_vsimem.py::test_gdal2tiles_vsimem
  /nix/store/7w00600cq836qg6gkc9d1hij9rlhkj91-gdal-3.13.0/lib/python3.13/site-packages/osgeo_utils/gdal2tiles.py:4749: DeprecationWarning: --legacy mode is deprecated and will be removed in GDAL 3.15. If you find yourself to need legacy mode and cannot find workarounds using 'gdal raster tile', please file a ticket at https://github.com/OSGeo/GDAL
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED gcore/misc.py::test_misc_12 - Failed: CreateCopy() into non existing dir fails without error message for driver BAG
= 1 failed, 20638 passed, 1892 skipped, 41 deselected, 5 xfailed, 2 warnings in 891.73s (0:14:51) =
100 - done.
error: Cannot build '/nix/store/abw3dwz1ikrzljzrp54c5m08n4348kja-gdal-3.13.0.drv'.
```
